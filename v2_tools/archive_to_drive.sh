#!/usr/bin/env bash
# archive_to_drive.sh — Safe, checksum-verified archival of lean-danish-law to Google Drive via rclone.
#
# Safety guarantees:
#   - Defaults to --dry-run (pass --execute to actually upload).
#   - In --dry-run mode, ZERO repository files or remote objects are created, modified, or deleted
#     (ephemeral OS temp files under $TMPDIR are removed automatically via EXIT trap).
#   - Uses `rclone copy` only (NEVER `move` or `sync --delete`): local and remote files are never deleted.
#   - Collision protection: live --execute aborts if REMOTE_BASE/SNAPSHOT_TAG already exists unless
#     --allow-overwrite is explicitly supplied.
#   - Immutable snapshot staging: live --execute copies core files into a temporary immutable staging
#     directory, computes the SHA-256 manifest over the staged snapshot, uploads from that staged
#     snapshot, and verifies the remote copy against the staged snapshot with `rclone check`.
#
# Usage:
#   ./v2_tools/archive_to_drive.sh                      # dry-run (default; zero repo/remote mutations)
#   ./v2_tools/archive_to_drive.sh --dry-run            # explicit dry-run
#   ./v2_tools/archive_to_drive.sh --execute            # live upload to ainders-drive:lean-danish-law/
#   ./v2_tools/archive_to_drive.sh --include-xml-cache  # also include data/xml_cache & data/html_fallback
#   ./v2_tools/archive_to_drive.sh --allow-overwrite    # allow writing into an existing remote tag

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
REMOTE_BASE="${RCLONE_REMOTE:-ainders-drive:lean-danish-law}"
SNAPSHOT_TAG="${SNAPSHOT_TAG:-$(date -u +%Y-%m-%d)}"

DRY_RUN=1
INCLUDE_XML_CACHE=0
ALLOW_OVERWRITE=0

for arg in "$@"; do
  case "$arg" in
    --dry-run)
      DRY_RUN=1
      ;;
    --execute|--live)
      DRY_RUN=0
      ;;
    --include-xml-cache)
      INCLUDE_XML_CACHE=1
      ;;
    --allow-overwrite)
      ALLOW_OVERWRITE=1
      ;;
    -h|--help)
      sed -n '2,23p' "$0"
      exit 0
      ;;
    *)
      echo "[error] Unknown argument: $arg" >&2
      exit 2
      ;;
  esac
done

if ! command -v rclone >/dev/null 2>&1; then
  echo "[error] rclone not found in PATH." >&2
  exit 1
fi

if ! command -v shasum >/dev/null 2>&1; then
  echo "[error] shasum not found in PATH." >&2
  exit 1
fi

echo "================================================================"
echo "lean-danish-law Google Drive Archival Script (v2.0.0)"
echo "  Repo root   : ${REPO_ROOT}"
echo "  Remote dest : ${REMOTE_BASE}/${SNAPSHOT_TAG}"
echo "  Mode        : $([ "${DRY_RUN}" -eq 1 ] && echo "DRY-RUN (default; zero repo or remote mutations)" || echo "LIVE EXECUTE (immutable staged snapshot)")"
echo "  XML cache   : $([ "${INCLUDE_XML_CACHE}" -eq 1 ] && echo "INCLUDED" || echo "excluded (pass --include-xml-cache to include)")"
echo "================================================================"

# 1. Verify rclone remote connectivity & tag collision guard (read-only)
REMOTE_NAME="${REMOTE_BASE%%:*}:"
echo "[1/4] Checking rclone remote connectivity (${REMOTE_NAME})..."
if ! rclone listremotes | grep -qx "${REMOTE_NAME}"; then
  echo "[error] rclone remote '${REMOTE_NAME}' is not configured." >&2
  exit 1
fi
rclone lsd "${REMOTE_NAME}" >/dev/null
echo "  [OK] Connected to ${REMOTE_NAME}"

if [[ "${DRY_RUN}" -eq 0 && "${ALLOW_OVERWRITE}" -eq 0 ]]; then
  if [[ -n "$(rclone lsf "${REMOTE_BASE}/${SNAPSHOT_TAG}" 2>/dev/null || true)" ]]; then
    echo "[error] Remote snapshot tag '${REMOTE_BASE}/${SNAPSHOT_TAG}' already exists. Choose a fresh SNAPSHOT_TAG or pass --allow-overwrite." >&2
    exit 1
  fi
fi

# 2. Verify existing frozen SHA-256 receipts locally (read-only)
echo "[2/4] Verifying local SHA-256 receipts..."
verify_sha_receipt() {
  local receipt_file="$1"
  local override_target="${2:-}"
  if [[ ! -f "${receipt_file}" ]]; then
    echo "  [FAIL] Required receipt missing: ${receipt_file}" >&2
    exit 1
  fi
  local line_count=0
  while IFS= read -r line || [[ -n "${line}" ]]; do
    [[ -z "${line}" ]] && continue
    local expected target_name target_path actual
    expected="${line%% *}"
    target_name="${line#* }"
    target_name="${target_name#"${target_name%%[![:space:]]*}"}"
    target_name="${target_name#\*}"

    if [[ -n "${override_target}" ]]; then
      target_path="${override_target}"
    elif [[ -f "${REPO_ROOT}/${target_name}" ]]; then
      target_path="${REPO_ROOT}/${target_name}"
    elif [[ -f "$(dirname "${receipt_file}")/${target_name}" ]]; then
      target_path="$(dirname "${receipt_file}")/${target_name}"
    else
      echo "  [FAIL] Target not found for receipt ${receipt_file}: ${target_name}" >&2
      exit 1
    fi

    actual="$(shasum -a 256 "${target_path}" | awk '{print $1}')"
    if [[ "${expected}" != "${actual}" ]]; then
      echo "  [FAIL] SHA-256 mismatch for ${target_path}!" >&2
      echo "         expected=${expected}" >&2
      echo "         actual  =${actual}" >&2
      exit 1
    fi
    echo "  [OK] $(basename "${target_path}") SHA-256 verified (${actual:0:16}...)"
    line_count=$((line_count + 1))
  done < "${receipt_file}"

  if [[ "${line_count}" -eq 0 ]]; then
    echo "  [FAIL] Empty SHA-256 receipt: ${receipt_file}" >&2
    exit 1
  fi
}

verify_sha_receipt "${REPO_ROOT}/data/manifest_tier2.sha256"
verify_sha_receipt "${REPO_ROOT}/data/catalog_tier2.sha256"
verify_sha_receipt "${REPO_ROOT}/data/catalog_tier1.sha256" "${REPO_ROOT}/data/catalog_tier1.json"

# 3. Build archival file list & immutable staged snapshot (ephemeral OS temp dir cleaned on EXIT)
echo "[3/4] Generating archival SHA-256 manifest..."
TMP_WORK="$(mktemp -d "${TMPDIR:-/tmp}/lean_dk_archive.XXXXXX")"
trap 'rm -rf "${TMP_WORK}"' EXIT
TMP_FILES_LIST="${TMP_WORK}/files.txt"
TMP_STAGE="${TMP_WORK}/stage"
TMP_ARCH_MANIFEST="${TMP_WORK}/archive_sha256_${SNAPSHOT_TAG}.txt"
mkdir -p "${TMP_STAGE}"

CORE_REL_PATHS=(
  "DkLaw/Basic.lean"
  "README.md"
  "CHANGELOG.md"
  "CITATION.cff"
  "REPRODUCE.md"
  "tools/analyze_corpus.py"
  "tools/colab_verify.py"
  "tools/generate.py"
  "tools/harvest.py"
  "tools/parse_xml.py"
  "tools/spot_check.py"
  "tools/verify.py"
  "data/catalog_tier1.json"
  "data/catalog_tier1.sha256"
  "data/catalog_tier2.json"
  "data/catalog_tier2.sha256"
  "data/manifest_tier1.json"
  "data/manifest_tier2.json"
  "data/manifest_tier2.sha256"
  "results/tier2/counts.json"
  "results/tier2/corpus_analysis.json"
  "results/tier2/colab_receipt_tier2.json"
  "results/tier2/tier2_forensic_report.md"
  "results/tier2/dangling_refs.csv"
  "results/tier2/broken_hjemmel.csv"
  "results/tier2/precision_sample.json"
  "results/tier2/precision_sample.md"
  "results/tier2/01_kernel_tcb_audit.md"
  "v2_tools/common.py"
  "v2_tools/blast_radius.py"
  "v2_tools/extract_staged_entries.py"
  "v2_tools/harvest_recent_amendments.py"
  "v2_tools/lsf_linter.py"
  "v2_tools/test_lsf_linter.py"
  "v2_tools/verify_rules.py"
  "v2_tools/build_graph.py"
  "v2_tools/zombie_audit.py"
  "v2_tools/parser_v8.py"
  "v2_tools/weekly_monitor.py"
  "v2_tools/test_monitor.py"
  "v2_tools/archive_to_drive.sh"
)

: > "${TMP_FILES_LIST}"
: > "${TMP_ARCH_MANIFEST}"
INCLUDED_COUNT=0
MISSING_COUNT=0
for rel in "${CORE_REL_PATHS[@]}"; do
  if [[ -f "${REPO_ROOT}/${rel}" ]]; then
    echo "${rel}" >> "${TMP_FILES_LIST}"
    if [[ "${DRY_RUN}" -eq 0 ]]; then
      mkdir -p "${TMP_STAGE}/$(dirname "${rel}")"
      cp -p "${REPO_ROOT}/${rel}" "${TMP_STAGE}/${rel}"
      (cd "${TMP_STAGE}" && shasum -a 256 "${rel}") >> "${TMP_ARCH_MANIFEST}"
    else
      (cd "${REPO_ROOT}" && shasum -a 256 "${rel}") >> "${TMP_ARCH_MANIFEST}"
    fi
    INCLUDED_COUNT=$((INCLUDED_COUNT + 1))
  else
    echo "  [FAIL] Expected archival file missing: ${rel}" >&2
    MISSING_COUNT=$((MISSING_COUNT + 1))
  fi
done

if [[ "${MISSING_COUNT}" -gt 0 ]]; then
  echo "[error] Aborting archival: ${MISSING_COUNT} required file(s) missing." >&2
  exit 1
fi

if [[ "${DRY_RUN}" -eq 0 ]]; then
  cp "${TMP_ARCH_MANIFEST}" "${TMP_STAGE}/archive_sha256_${SNAPSHOT_TAG}.txt"
  echo "archive_sha256_${SNAPSHOT_TAG}.txt" >> "${TMP_FILES_LIST}"
  echo "  [OK] Staged & checksummed ${INCLUDED_COUNT} immutable archival files"
else
  echo "  [OK] Checksummed ${INCLUDED_COUNT} archival files (dry-run; no repo files written)"
fi

# 4. Run rclone copy (with --dry-run by default)
RCLONE_FLAGS=(
  --files-from "${TMP_FILES_LIST}"
  --checksum
  --transfers 4
  --checkers 4
  --stats-one-line
  --verbose
)
if [[ "${DRY_RUN}" -eq 1 ]]; then
  RCLONE_FLAGS+=(--dry-run)
  SRC_ROOT="${REPO_ROOT}"
else
  SRC_ROOT="${TMP_STAGE}"
fi

echo "[4/4] Running rclone copy -> ${REMOTE_BASE}/${SNAPSHOT_TAG}/ ..."
rclone copy "${SRC_ROOT}" "${REMOTE_BASE}/${SNAPSHOT_TAG}" "${RCLONE_FLAGS[@]}"

if [[ "${INCLUDE_XML_CACHE}" -eq 1 ]]; then
  XML_FLAGS=(--checksum --transfers 4 --checkers 4 --stats-one-line --verbose)
  if [[ "${DRY_RUN}" -eq 1 ]]; then
    XML_FLAGS+=(--dry-run)
  fi
  echo "[4b] Copying data/xml_cache -> ${REMOTE_BASE}/${SNAPSHOT_TAG}/data/xml_cache ..."
  rclone copy "${REPO_ROOT}/data/xml_cache" "${REMOTE_BASE}/${SNAPSHOT_TAG}/data/xml_cache" "${XML_FLAGS[@]}"
  echo "[4c] Copying data/html_fallback -> ${REMOTE_BASE}/${SNAPSHOT_TAG}/data/html_fallback ..."
  rclone copy "${REPO_ROOT}/data/html_fallback" "${REMOTE_BASE}/${SNAPSHOT_TAG}/data/html_fallback" "${XML_FLAGS[@]}"
fi

if [[ "${DRY_RUN}" -eq 0 ]]; then
  echo "[verify] Running rclone check against immutable staged snapshot ${TMP_STAGE} ..."
  rclone check "${TMP_STAGE}" "${REMOTE_BASE}/${SNAPSHOT_TAG}" --files-from "${TMP_FILES_LIST}" --one-way
  echo "[verify] Verifying staged SHA-256 manifest integrity ..."
  (cd "${TMP_STAGE}" && shasum -a 256 -c "archive_sha256_${SNAPSHOT_TAG}.txt" >/dev/null)
  if [[ "${INCLUDE_XML_CACHE}" -eq 1 ]]; then
    echo "[verify] Running rclone check on data/xml_cache and data/html_fallback ..."
    rclone check "${REPO_ROOT}/data/xml_cache" "${REMOTE_BASE}/${SNAPSHOT_TAG}/data/xml_cache" --one-way
    rclone check "${REPO_ROOT}/data/html_fallback" "${REMOTE_BASE}/${SNAPSHOT_TAG}/data/html_fallback" --one-way
  fi
  echo "[DONE] Live archival + immutable snapshot check completed with zero errors."
else
  echo "[DONE] Dry-run completed cleanly. Zero repository files or remote objects were modified or deleted (ephemeral OS temp files cleaned on exit)."
fi
