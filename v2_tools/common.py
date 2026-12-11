"""Shared portable path & toolchain resolution for `lean-danish-law` v2_tools.

All paths resolve dynamically from the repository root (or `LEAN_DANISH_LAW_ROOT`
environment variable), with zero machine-specific hardcoded paths.
"""
from __future__ import annotations

import os
from pathlib import Path


def get_repo_root() -> Path:
    env_root = os.environ.get("LEAN_DANISH_LAW_ROOT")
    if env_root:
        return Path(env_root).expanduser().resolve()
    return Path(__file__).resolve().parent.parent


REPO_ROOT: Path = get_repo_root()
DATA_DIR: Path = REPO_ROOT / "data"
PARSED_TIER2_PATH: Path = DATA_DIR / "parsed_tier2.json"
XML_CACHE_DIR: Path = DATA_DIR / "xml_cache"
HTML_FALLBACK_DIR: Path = DATA_DIR / "html_fallback"
MANIFEST_TIER2_PATH: Path = DATA_DIR / "manifest_tier2.json"
RESULTS_V2_DIR: Path = REPO_ROOT / "results" / "v2"
REALM_PARTITION_MAP_PATH: Path = RESULTS_V2_DIR / "realm_partition_map.json"


def load_realm_partition_map() -> dict[str, str]:
    """Load Track 8's kernel-verified canonical DK/GL/FO realm partition (10,142 instruments)."""
    import json

    if REALM_PARTITION_MAP_PATH.is_file():
        return json.loads(REALM_PARTITION_MAP_PATH.read_text(encoding="utf-8"))
    fallback = REPO_ROOT / "sprint_v2" / "fable_kongehjerne" / "builds" / "track8_realm_identity_partition" / "instrument_identity.json"
    if fallback.is_file():
        raw = json.loads(fallback.read_text(encoding="utf-8"))
        return {k: v["jurisdiction"] for k, v in raw.items()}
    raise FileNotFoundError(f"Missing canonical Track 8 realm partition map: {REALM_PARTITION_MAP_PATH}")


def get_bills_cache_dir(explicit: Path | None = None) -> Path:
    if explicit is not None:
        return explicit.expanduser().resolve()
    env_dir = os.environ.get("DKLAW_BILLS_CACHE_DIR")
    if env_dir:
        return Path(env_dir).expanduser().resolve()
    candidates = [
        REPO_ROOT / "results" / "v2" / "bills_cache",
        REPO_ROOT / "data" / "bills_cache",
        REPO_ROOT / "sprint_v2" / "track2_lsf_linter" / "bills_cache",
    ]
    for c in candidates:
        if c.is_dir():
            return c
    return candidates[0]


def get_elan_env() -> dict[str, str]:
    env = os.environ.copy()
    elan = env.get("ELAN_HOME")
    if not elan:
        home_elan = Path.home() / ".elan"
        if home_elan.is_dir():
            elan = str(home_elan)
    if elan:
        env["ELAN_HOME"] = elan
        elan_bin = str(Path(elan) / "bin")
        if elan_bin not in env.get("PATH", "").split(os.pathsep):
            env["PATH"] = f"{elan_bin}{os.pathsep}{env.get('PATH', '')}"
    return env
