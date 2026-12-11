#!/usr/bin/env python3
"""
Step 3 — Layer-2 Reference Graph Decontamination & Track 4 Headline Delta
=========================================================================
Rebuilds the Layer-2 reference graph from `data/parsed_tier2.json` using the
kernel-verified DK/GL/FO partition (`instrument_identity.json`):

  1. Cross-jurisdiction citations (`realm(u) != realm(v)`) are partitioned into:
       - `explicit_cross_realm_reference` (constitutional/realm-wide acts, explicit
         territorial qualifiers in phrase, explicit law number/date, or verified
         substantive cross-border incorporation) — PRESERVED in
         `L2_decontaminated_all_realms`, excluded from strictly intra-realm subgraphs;
       - `homonymy_collision` — resolved to the unambiguous same-jurisdiction
         counterpart when one exists (checking for internal consolidation-family
         self-references BEFORE excluding `u` so internal refs are logged as
         `recovered_internal_self_ref` rather than turned into bogus cross-edition
         edges!), or DROPPED-WITH-LOG otherwise.
  2. Recomputes Track 4's headline metrics (edge counts, citation instances,
     active nodes, mutual 2-cycles, non-trivial SCCs, Giant Core, Bow-Tie,
     PageRank [d=0.85, tol=1e-10], and Top-20 unique/weighted citations) across:
       - `L2_raw` (10,142 nodes — reproduces Track 4's exact baseline)
       - `L2_decontaminated_all_realms` (10,142 nodes — 0 homonymy collisions;
         preserves intra-realm re-resolutions + explicit cross-realm references)
       - `L2_strict_disjoint_realms` (10,142 nodes — strict DK ⊔ GL ⊔ FO, 0 cross-realm edges)
       - `L2_metropolitan_DK` (pure metropolitan Danish subgraph)
       - `L2_metropolitan_DK_no_artifact` (excluding Track 4's verified
         EXCLUDED-ARTIFACT-01 + 6 DK parser misattributions)
       - `L2_greenland_GL` and `L2_faroe_FO` (plus `L2_faroe_FO_no_misattr`)
       - `Combined_substantive_raw` and `Combined_substantive_metropolitan_DK`
  3. Reconciles every single citation between Track 4's `2,839` cross-territorial
     figure (`PHASE_B_AUDIT.md`) and our formal XML-marker partition count to the
     exact integer.

Zero network calls. Writes ONLY inside the assigned build directory.
"""
from __future__ import annotations

import json
import re
import time
from collections import Counter, defaultdict, deque
import sys
from pathlib import Path

BUILD_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(BUILD_DIR.parent))
import common

ROOT = common.REPO_ROOT
PARSED_PATH = common.PARSED_TIER2_PATH
HTML_DIR = common.HTML_FALLBACK_DIR
TRACK4_METRICS_PATH = ROOT / "sprint_v2" / "track4_complexity_graph" / "graph_metrics.json"
IDENTITY_PATH = BUILD_DIR / "instrument_identity.json"

EXCLUDED_ARTIFACT_EDGES: set[tuple[str, str]] = {
    ("A20240028029", "B20260011205"),
}
VERIFIED_PARSER_MISATTRIBUTIONS: set[tuple[str, str, str, str]] = {
    ("B20230112905", "B20170007205", "§ 8, stk. 2", "10"),
    ("B20260071805", "B20260073105", "§ 134, stk. 1", "16"),
    ("B20260071805", "B20260073105", "§ 134, stk. 1", "37"),
    ("B20260071805", "B20260073105", "§ 135, stk. 1", "16"),
    ("B20260071805", "B20260073105", "§ 135, stk. 1", "37"),
}
# Inherited upstream CYCLE-05 parser misattribution on Faroese twin (B20230093605 only has §§ 1-6)
VERIFIED_FO_PARSER_MISATTRIBUTIONS: set[tuple[str, str, str, str]] = {
    ("B20230093805", "B20230093605", "§ 8, stk. 2", "10"),
}

# Constitutional / Realm-wide devolution statutes governing cross-realm competence across DK/GL/FO
REALM_WIDE_CONSTITUTIONAL_ACCNS: set[str] = {
    "A19530016930",  # Danmarks Riges Grundlov
    "A20090047330",  # Lov om Grønlands Selvstyre
    "A19480013730",  # Lov om Færøernes Hjemmestyre
    "A20050057830",  # Lov om de færøske myndigheders overtagelse af sager og sagsområder
    "A20050057930",  # Lov om Færøernes landsstyres indgåelse af folkeretlige aftaler
}

RE_EXPLICIT_LAW_NUM_DATE = re.compile(
    r"\b(?:lov|anordning|bekendtgørelse)\s+nr\.\s*\d+\s+af\s+\d+", re.I
)
RE_EXPLICIT_QUAL_GL = re.compile(r"\b(?:for|i|ved)\s+grønland\b|grønlands\b", re.I)
RE_EXPLICIT_QUAL_FO = re.compile(r"\b(?:for|på|ved)\s+færøer?ne\b|færøernes\b", re.I)
RE_EXPLICIT_QUAL_DK = re.compile(r"\b(?:for|i)\s+danmark\b", re.I)


def classify_explicit_cross_realm(
    ju: str, jv: str, u_doc: dict, v_doc: dict, phrase: str
) -> str | None:
    """Return explicit cross-realm category if citation is genuinely cross-realm (not homonymy)."""
    v_accn = v_doc["accn"]
    if v_accn in REALM_WIDE_CONSTITUTIONAL_ACCNS:
        return "constitutional_realm_wide"
    if jv == "GL" and RE_EXPLICIT_QUAL_GL.search(phrase):
        return "explicit_territorial_qualifier"
    if jv == "FO" and RE_EXPLICIT_QUAL_FO.search(phrase):
        return "explicit_territorial_qualifier"
    if jv == "DK" and RE_EXPLICIT_QUAL_DK.search(phrase):
        return "explicit_territorial_qualifier"
    if RE_EXPLICIT_LAW_NUM_DATE.search(phrase):
        return "explicit_law_number_date"
    # Substantive cross-border transfer: GL/FO order expressly governing transfer "i Danmark"
    # citing metropolitan Straffuldbyrdelsesloven (e.g. B20190074805 § 3, stk. 2)
    if (
        ju in ("GL", "FO")
        and jv == "DK"
        and v_accn == "A20260098229"
        and re.search(r"\bi\s+danmark\b", u_doc.get("title") or "", re.I)
    ):
        return "substantive_cross_border_incorporation"
    return None


def max_numeric_para(doc: dict) -> int:
    mx = 0
    for p in doc.get("paras", {}).keys():
        m = re.match(r"^(\d+)", p.strip())
        if m:
            val = int(m.group(1))
            if val > mx:
                mx = val
    return mx


def norm_title(s: str) -> str:
    s = " ".join(s.split()).lower()
    s = re.sub(r"\(\*\s*\d+\)", "", s)
    s = re.sub(r"\s*\([^)]*\)\s*$", "", s)
    s = re.sub(r"[.,;:]+$", "", s)
    return " ".join(s.split())


def strip_territory(s: str) -> str:
    s = re.sub(r"\b(?:for|i|på|ved)\s+(?:grønland|færøer?ne)\b", " ", s, flags=re.I)
    return " ".join(s.split())


def build_realm_registry(docs: list[dict], identity: dict[str, dict]) -> dict[str, dict[str, list[dict]]]:
    """Deterministic per-realm title / popularTitle / statutory-stem lookup registry."""
    reg: dict[str, dict[str, list[dict]]] = {
        "DK": defaultdict(list),
        "GL": defaultdict(list),
        "FO": defaultdict(list),
    }
    for d in docs:
        accn = d["accn"]
        jur = identity[accn]["jurisdiction"]
        title = d.get("title") or ""
        pop = d.get("popularTitle") or ""
        keys: set[str] = set()

        if pop:
            for part in re.split(r"[;/]", pop):
                p = norm_title(part)
                if len(p) >= 4:
                    keys.add(p)
                    keys.add(strip_territory(p))

        m_par = re.search(r"\(([^()]{4,60})\)\s*$", title.strip())
        if m_par:
            pt = norm_title(m_par.group(1))
            if pt and not pt.startswith("*"):
                keys.add(pt)

        tn = norm_title(title)
        for pref in (
            "bekendtgørelse af ",
            "lovbekendtgørelse af ",
            "bekendtgørelse for grønland af ",
            "bekendtgørelse for færøerne af ",
        ):
            if tn.startswith(pref):
                base = tn[len(pref) :].strip()
                keys.add(base)
                keys.add(strip_territory(base))
                break
        else:
            keys.add(tn)
            keys.add(strip_territory(tn))

        # Standard Danish statutory morphological equivalents across realms
        if "fuldbyrdelse af straf" in tn and d["docType"] in ("LOVH", "LBKH"):
            keys.update({"straffuldbyrdelsesloven", "straffuldbyrdelseslov"})
        if "arbejdsskadesikring" in tn and d["docType"] in ("LOVH", "LBKH"):
            keys.update({"arbejdsskadesikringsloven", "lov om arbejdsskadesikring"})
        if "arbejdsmiljø" in tn and d["docType"] in ("LOVH", "LBKH"):
            keys.update({"arbejdsmiljøloven", "lov om arbejdsmiljø"})
        if "lov om luftfart" in strip_territory(tn) and d["docType"] in ("LOVH", "LBKH"):
            keys.update({"luftfartsloven", "lov om luftfart"})
        if "retsplejelov" in tn and d["docType"] in ("LOVH", "LBKH"):
            keys.add("retsplejeloven")
        if "færdselslov" in tn and d["docType"] in ("LOVH", "LBKH"):
            keys.add("færdselsloven")

        for k in keys:
            k = k.strip(" .,;:")
            for suf in (" m.v", " m.m"):
                if k.endswith(suf) and len(k) - len(suf) >= 4:
                    reg[jur][k[: -len(suf)].strip()].append(d)
            if len(k) >= 4:
                reg[jur][k].append(d)
    return reg


def pick_best_candidate(
    cands: list[dict], prefer_primary: bool, exclude_accn: str | None = None
) -> dict | None:
    uniq = {d["accn"]: d for d in cands if exclude_accn is None or d["accn"] != exclude_accn}
    if not uniq:
        return None
    vals = list(uniq.values())
    if prefer_primary:
        prims = [d for d in vals if d["docType"] in ("LBKH", "LOVH")]
        if prims:
            vals = prims
    # Prefer consolidated LBKH over LOVH, then newest accession number
    vals.sort(key=lambda d: (1 if d["docType"] == "LBKH" else 0, d["accn"]), reverse=True)
    return vals[0]


def norm_phrase_keys(phrase: str) -> list[str]:
    p = " ".join(phrase.split()).lower().strip(" .,;:")
    out = [p]
    if p.endswith("lovens") or p.endswith("bekendtgørelsens"):
        out.append(p[:-1])
    elif p.endswith("s") and len(p) > 6:
        out.append(p[:-1])
    return out


def tarjan_scc(nodes: list[str], adj: dict[str, set[str]]) -> list[list[str]]:
    index_counter = 0
    indices: dict[str, int] = {}
    lowlink: dict[str, int] = {}
    on_stack: set[str] = set()
    stack: list[str] = []
    sccs: list[list[str]] = []

    for start in nodes:
        if start in indices:
            continue
        call_stack: list[tuple[str, list[str], int]] = [(start, sorted(adj.get(start, ())), 0)]
        indices[start] = lowlink[start] = index_counter
        index_counter += 1
        stack.append(start)
        on_stack.add(start)

        while call_stack:
            v, nbrs, idx = call_stack[-1]
            if idx < len(nbrs):
                call_stack[-1] = (v, nbrs, idx + 1)
                w = nbrs[idx]
                if w not in indices:
                    indices[w] = lowlink[w] = index_counter
                    index_counter += 1
                    stack.append(w)
                    on_stack.add(w)
                    call_stack.append((w, sorted(adj.get(w, ())), 0))
                elif w in on_stack:
                    if indices[w] < lowlink[v]:
                        lowlink[v] = indices[w]
            else:
                call_stack.pop()
                if lowlink[v] == indices[v]:
                    comp = []
                    while True:
                        w = stack.pop()
                        on_stack.remove(w)
                        comp.append(w)
                        if w == v:
                            break
                    sccs.append(comp)
                if call_stack:
                    parent = call_stack[-1][0]
                    if lowlink[v] < lowlink[parent]:
                        lowlink[parent] = lowlink[v]
    return sccs


def largest_wcc_size(nodes: list[str], adj: dict[str, set[str]]) -> int:
    undir: dict[str, set[str]] = defaultdict(set)
    for u, nbrs in adj.items():
        for v in nbrs:
            undir[u].add(v)
            undir[v].add(u)
    vis: set[str] = set()
    best = 0
    for n in nodes:
        if n in vis:
            continue
        cnt = 0
        q = deque([n])
        vis.add(n)
        while q:
            u = q.popleft()
            cnt += 1
            for w in undir.get(u, ()):
                if w not in vis:
                    vis.add(w)
                    q.append(w)
        if cnt > best:
            best = cnt
    return best


def compute_pagerank(
    nodes: list[str],
    adj: dict[str, set[str]],
    damping: float = 0.85,
    max_iter: int = 150,
    tol: float = 1e-10,
) -> dict[str, float]:
    n = len(nodes)
    if n == 0:
        return {}
    pr = {u: 1.0 / n for u in nodes}
    out_deg = {u: len(adj.get(u, ())) for u in nodes}
    in_adj: dict[str, list[str]] = defaultdict(list)
    for u in nodes:
        for v in adj.get(u, ()):
            in_adj[v].append(u)
    dangling = [u for u in nodes if out_deg[u] == 0]
    for _ in range(max_iter):
        dangling_sum = sum(pr[u] for u in dangling)
        base = (1.0 - damping) / n + damping * dangling_sum / n
        new_pr = {}
        diff = 0.0
        for u in nodes:
            val = base + damping * sum(pr[p] / out_deg[p] for p in in_adj.get(u, ()))
            new_pr[u] = val
            diff += abs(val - pr[u])
        pr = new_pr
        if diff < tol:
            break
    return pr


def summarize_graph(
    name: str,
    nodes: list[str],
    adj: dict[str, set[str]],
    weights: dict[tuple[str, str], int],
    docs_by_accn: dict[str, dict],
    identity: dict[str, dict],
) -> tuple[dict, dict[str, float]]:
    in_deg = Counter()
    out_deg = Counter()
    w_in = Counter()
    w_out = Counter()
    total_edges = 0
    total_instances = 0
    mutual_pairs = 0

    for u, nbrs in adj.items():
        out_deg[u] = len(nbrs)
        total_edges += len(nbrs)
        for v in nbrs:
            in_deg[v] += 1
            w = weights.get((u, v), 1)
            w_out[u] += w
            w_in[v] += w
            total_instances += w
            if u < v and u in adj.get(v, ()):
                mutual_pairs += 1

    active_nodes = sum(1 for u in nodes if out_deg[u] > 0 or in_deg[u] > 0)
    sccs = tarjan_scc(nodes, adj)
    nontrivial_sccs = [c for c in sccs if len(c) >= 2]
    largest_scc = max((len(c) for c in sccs), default=0)
    lwcc = largest_wcc_size(nodes, adj)
    pr = compute_pagerank(nodes, adj)

    def fmt_hub(u: str, val: int, extra: dict) -> dict:
        d = docs_by_accn[u]
        item = {
            "accn": u,
            "jurisdiction": identity[u]["jurisdiction"],
            "docType": d["docType"],
            "shortName": d["shortName"],
            "title": d.get("popularTitle") or d["title"],
            "value": val,
            "pagerank": round(pr.get(u, 0.0), 6),
        }
        item.update(extra)
        return item

    top_in_unique = [
        fmt_hub(u, cnt, {"weighted_in": w_in[u], "out_degree": out_deg[u]})
        for u, cnt in in_deg.most_common(20)
    ]
    top_in_weighted = [
        fmt_hub(u, cnt, {"unique_in": in_deg[u], "out_degree": out_deg[u]})
        for u, cnt in w_in.most_common(20)
    ]

    summary = {
        "layer": name,
        "nodes_total": len(nodes),
        "active_nodes": active_nodes,
        "isolated_nodes": len(nodes) - active_nodes,
        "unique_directed_edges": total_edges,
        "total_edge_instances": total_instances,
        "mutual_pairs_2cycles": mutual_pairs,
        "largest_wcc_size": lwcc,
        "scc_nontrivial_count": len(nontrivial_sccs),
        "largest_scc_size": largest_scc,
        "scc_size_distribution": dict(sorted(Counter(len(c) for c in nontrivial_sccs).items(), reverse=True)),
        "top_20_in_degree_unique": top_in_unique,
        "top_20_in_degree_weighted": top_in_weighted,
    }
    return summary, pr


def run_decontamination() -> dict:
    t0 = time.time()
    parsed = json.loads(PARSED_PATH.read_text(encoding="utf-8"))
    docs = parsed["documents"]
    docs_by_accn = {d["accn"]: d for d in docs}
    identity = json.loads(IDENTITY_PATH.read_text(encoding="utf-8"))
    node_set = set(docs_by_accn.keys())

    all_nodes = sorted(node_set)
    dk_nodes = sorted(a for a in all_nodes if identity[a]["jurisdiction"] == "DK")
    gl_nodes = sorted(a for a in all_nodes if identity[a]["jurisdiction"] == "GL")
    fo_nodes = sorted(a for a in all_nodes if identity[a]["jurisdiction"] == "FO")
    dk_set, gl_set, fo_set = set(dk_nodes), set(gl_nodes), set(fo_nodes)

    realm_reg = build_realm_registry(docs, identity)

    # Track 4's baseline territorial set (for exact integer reconciliation against 2,839)
    re_t4 = re.compile(r"færø|grønl", re.I)
    t4_terr_set: set[str] = set()
    for d in docs:
        a = d["accn"]
        geo_id = None
        hp = HTML_DIR / f"{a}.json"
        if hp.exists():
            hj = json.loads(hp.read_text(encoding="utf-8"))
            if isinstance(hj, list) and hj:
                geo_id = hj[0].get("geografiskDaekningId")
        if re_t4.search((d.get("title") or "") + " " + (d.get("popularTitle") or "")) or geo_id in (10, 20):
            t4_terr_set.add(a)

    # Graph containers
    adj_l2_raw: dict[str, set[str]] = defaultdict(set)
    w_l2_raw: Counter = Counter()

    adj_l2_decontam: dict[str, set[str]] = defaultdict(set)
    w_l2_decontam: Counter = Counter()

    adj_l2_disjoint: dict[str, set[str]] = defaultdict(set)
    w_l2_disjoint: Counter = Counter()

    adj_l2_dk: dict[str, set[str]] = defaultdict(set)
    w_l2_dk: Counter = Counter()

    adj_l2_dk_noart: dict[str, set[str]] = defaultdict(set)
    w_l2_dk_noart: Counter = Counter()

    adj_l2_gl: dict[str, set[str]] = defaultdict(set)
    w_l2_gl: Counter = Counter()

    adj_l2_fo: dict[str, set[str]] = defaultdict(set)
    w_l2_fo: Counter = Counter()

    adj_l2_fo_nomis: dict[str, set[str]] = defaultdict(set)
    w_l2_fo_nomis: Counter = Counter()

    adj_sub_raw: dict[str, set[str]] = defaultdict(set)
    w_sub_raw: Counter = Counter()

    adj_sub_dk: dict[str, set[str]] = defaultdict(set)
    w_sub_dk: Counter = Counter()

    # Cross-jurisdiction audit logs
    cross_by_dir: Counter = Counter()
    explicit_cross_by_cat: Counter = Counter()
    explicit_cross_pairs: Counter = Counter()
    homonymy_by_dir: Counter = Counter()
    resolved_count = 0
    resolved_para_ok = 0
    recovered_self_ref_count = 0
    recovered_self_refs_log: list[dict] = []
    dropped_count = 0
    resolved_remappings: Counter = Counter()
    dropped_pairs: Counter = Counter()
    dropped_by_target: Counter = Counter()
    dropped_by_target_sources: dict[str, set[str]] = defaultdict(set)
    cross_by_target_raw: Counter = Counter()
    cross_by_target_sources: dict[str, set[str]] = defaultdict(set)
    failed_tp_audit: Counter = Counter()
    homonymy_edges_remaining_set: set[tuple[str, str]] = set()

    # Exact reconciliation buckets vs Track 4's 2,839
    t4_cross_total = 0
    both_flagged_total = 0
    t4_only_fp_by_src: Counter = Counter()  # Track 4 flagged, our classifier kept same-realm (DK)
    ours_only_fn_by_pair: Counter = Counter()  # Our classifier caught, Track 4 missed (hidden GL/FO or GL<->FO)

    for d in docs:
        u = d["accn"]
        ju = identity[u]["jurisdiction"]
        t4_u = u in t4_terr_set

        # L1 <Concerns>
        u_same_concerns = []
        for m in d.get("metaRefs", []):
            v = m.get("targetAccn", "")
            rid = m.get("refId", "")
            if v == u or v not in node_set:
                continue
            if rid.startswith("concerns"):
                adj_sub_raw[u].add(v)
                w_sub_raw[(u, v)] += 1
                jv = identity[v]["jurisdiction"]
                if ju == jv:
                    u_same_concerns.append(v)
                if ju == "DK" and jv == "DK":
                    adj_sub_dk[u].add(v)
                    w_sub_dk[(u, v)] += 1

        # L2 extRefs
        for e in d.get("extRefs", []):
            v = e.get("targetAccn", "")
            if v == u or v not in node_set:
                continue
            jv = identity[v]["jurisdiction"]
            t4_v = v in t4_terr_set

            # Raw L2 + Combined
            adj_l2_raw[u].add(v)
            w_l2_raw[(u, v)] += 1
            adj_sub_raw[u].add(v)
            w_sub_raw[(u, v)] += 1

            is_t4_cross = t4_u != t4_v
            is_our_cross = ju != jv
            if is_t4_cross:
                t4_cross_total += 1
            if is_t4_cross and is_our_cross:
                both_flagged_total += 1
            elif is_t4_cross and not is_our_cross:
                t4_only_fp_by_src[(u, v)] += 1
            elif is_our_cross and not is_t4_cross:
                ours_only_fn_by_pair[(ju, jv, u, v)] += 1

            is_art = (u, v) in EXCLUDED_ARTIFACT_EDGES
            is_mis = (u, v, e.get("site", ""), e.get("targetPara", "")) in VERIFIED_PARSER_MISATTRIBUTIONS

            if not is_our_cross:
                # Same-jurisdiction citation — keep directly
                adj_l2_decontam[u].add(v)
                w_l2_decontam[(u, v)] += 1
                adj_l2_disjoint[u].add(v)
                w_l2_disjoint[(u, v)] += 1
                if ju == "DK":
                    adj_l2_dk[u].add(v)
                    w_l2_dk[(u, v)] += 1
                    adj_sub_dk[u].add(v)
                    w_sub_dk[(u, v)] += 1
                    if not is_art and not is_mis:
                        adj_l2_dk_noart[u].add(v)
                        w_l2_dk_noart[(u, v)] += 1
                elif ju == "GL":
                    adj_l2_gl[u].add(v)
                    w_l2_gl[(u, v)] += 1
                elif ju == "FO":
                    adj_l2_fo[u].add(v)
                    w_l2_fo[(u, v)] += 1
                    if (u, v, e.get("site", ""), e.get("targetPara", "")) not in VERIFIED_FO_PARSER_MISATTRIBUTIONS:
                        adj_l2_fo_nomis[u].add(v)
                        w_l2_fo_nomis[(u, v)] += 1
            else:
                # Cross-jurisdiction edge: separate explicit cross-realm refs from homonymy collisions!
                cross_by_dir[(ju, jv)] += 1
                cross_by_target_raw[v] += 1
                cross_by_target_sources[v].add(u)

                phrase = e.get("phrase", "")
                tp = e.get("targetPara", "")
                site = e.get("site", "")
                target_doc = docs_by_accn[v]

                exp_cat = classify_explicit_cross_realm(ju, jv, d, target_doc, phrase)
                if exp_cat is not None:
                    # Genuine explicit cross-realm citation: preserve in L2_decontaminated_all_realms,
                    # exclude from strictly intra-realm subgraphs (L2_metropolitan_DK / GL / FO)
                    explicit_cross_by_cat[exp_cat] += 1
                    explicit_cross_pairs[(exp_cat, ju, jv, u, v, phrase)] += 1
                    adj_l2_decontam[u].add(v)
                    w_l2_decontam[(u, v)] += 1
                    continue

                # Candidate homonymy collision: look up same-realm counterpart BEFORE excluding u
                prefer_prim = target_doc["docType"] in ("LOVH", "LBKH")
                cand = None
                is_internal_self_ref = False
                if "enabling parent act" in phrase.lower():
                    if len(set(u_same_concerns)) == 1:
                        cand = docs_by_accn[u_same_concerns[0]]
                if cand is None:
                    keys_to_try = norm_phrase_keys(phrase)
                    if target_doc.get("popularTitle"):
                        keys_to_try.append(norm_title(target_doc["popularTitle"]))
                    for k in keys_to_try:
                        c_list = realm_reg[ju].get(k)
                        if c_list:
                            c_accns = {c["accn"] for c in c_list}
                            best_all = pick_best_candidate(c_list, prefer_prim, exclude_accn=None)
                            if best_all is not None and u in c_accns:
                                # P0-01 fix: if u belongs to the same consolidation statute family
                                # (multiple editions sharing exact normalized title), this is an
                                # internal self-reference — NEVER redirect onto a sibling edition!
                                if (
                                    len(c_accns) > 1
                                    and norm_title(best_all["title"]) == norm_title(d["title"])
                                ):
                                    is_internal_self_ref = True
                                    break
                                # If u is the only same-realm match (e.g. A20260064429 citing DK
                                # 'lov om arbejdsskadesikring'), do not emit a self-loop.
                                cand = pick_best_candidate(c_list, prefer_prim, exclude_accn=u)
                                if cand is not None:
                                    break
                            elif best_all is not None:
                                cand = best_all
                                break

                if is_internal_self_ref:
                    homonymy_by_dir[(ju, jv)] += 1
                    recovered_self_ref_count += 1
                    recovered_self_refs_log.append(
                        {
                            "realm": ju,
                            "accn": u,
                            "title": d["title"],
                            "raw_wrong_target_accn": v,
                            "site": site,
                            "phrase": phrase,
                            "targetPara": tp,
                            "target_para_exists_in_self": (not tp or tp in d.get("paras", {})),
                        }
                    )
                    continue

                # Numeric-range safeguard (P1-02): if a consolidated same-realm LBKH candidate
                # has a strictly lower max § than targetPara while metropolitan v DOES contain
                # targetPara (e.g. A20250064229 § 140, stk. 3 -> DK Retsplejeloven § 1018,
                # whereas GL Retsplejelov A20250100729 max § is 745), preserve as substantive
                # cross-border incorporation rather than forcing a broken re-resolution.
                if (
                    cand is not None
                    and cand["docType"] == "LBKH"
                    and len(cand.get("paras", {})) >= 50
                    and tp
                    and tp not in cand.get("paras", {})
                    and tp in target_doc.get("paras", {})
                ):
                    m_tp = re.match(r"^(\d+)", tp.strip())
                    if m_tp and int(m_tp.group(1)) > max_numeric_para(cand):
                        explicit_cross_by_cat["substantive_cross_border_incorporation"] += 1
                        explicit_cross_pairs[
                            ("substantive_cross_border_incorporation", ju, jv, u, v, f"{phrase} § {tp}")
                        ] += 1
                        adj_l2_decontam[u].add(v)
                        w_l2_decontam[(u, v)] += 1
                        continue

                homonymy_by_dir[(ju, jv)] += 1
                if cand is not None:
                    new_v = cand["accn"]
                    resolved_count += 1
                    if not tp or tp in cand.get("paras", {}):
                        resolved_para_ok += 1
                    else:
                        if len(cand.get("paras", {})) == 0:
                            fail_cat = "pre_2008_html_stub_empty_paras"
                        elif (u, new_v, site, tp) in VERIFIED_FO_PARSER_MISATTRIBUTIONS:
                            fail_cat = "inherited_upstream_parser_misattribution"
                        elif cand["docType"] == "LOVH":
                            fail_cat = "post_enactment_unconsolidated_amendment"
                        else:
                            fail_cat = "other_missing_target_para"
                        failed_tp_audit[(fail_cat, ju, u, new_v, phrase, tp)] += 1
                    resolved_remappings[(ju, v, new_v)] += 1

                    adj_l2_decontam[u].add(new_v)
                    w_l2_decontam[(u, new_v)] += 1
                    adj_l2_disjoint[u].add(new_v)
                    w_l2_disjoint[(u, new_v)] += 1
                    if ju == "DK":
                        adj_l2_dk[u].add(new_v)
                        w_l2_dk[(u, new_v)] += 1
                        adj_sub_dk[u].add(new_v)
                        w_sub_dk[(u, new_v)] += 1
                        adj_l2_dk_noart[u].add(new_v)
                        w_l2_dk_noart[(u, new_v)] += 1
                    elif ju == "GL":
                        adj_l2_gl[u].add(new_v)
                        w_l2_gl[(u, new_v)] += 1
                    elif ju == "FO":
                        adj_l2_fo[u].add(new_v)
                        w_l2_fo[(u, new_v)] += 1
                        if (u, new_v, site, tp) not in VERIFIED_FO_PARSER_MISATTRIBUTIONS:
                            adj_l2_fo_nomis[u].add(new_v)
                            w_l2_fo_nomis[(u, new_v)] += 1
                else:
                    dropped_count += 1
                    dropped_pairs[(ju, jv, u, v)] += 1
                    dropped_by_target[v] += 1
                    dropped_by_target_sources[v].add(u)

    # Verify zero cross-jurisdiction edges in strict disjoint graph and zero homonymies in decontaminated graph
    remaining_cross_disjoint = sum(
        1 for u, nbrs in adj_l2_disjoint.items() for v in nbrs
        if identity[u]["jurisdiction"] != identity[v]["jurisdiction"]
    )
    assert remaining_cross_disjoint == 0, f"Expected 0 cross-realm edges in disjoint graph, found {remaining_cross_disjoint}"
    explicit_edge_set = {(u, v) for (_cat, _ju, _jv, u, v, _ph) in explicit_cross_pairs.keys()}
    remaining_homonymies = sum(
        1 for u, nbrs in adj_l2_decontam.items() for v in nbrs
        if identity[u]["jurisdiction"] != identity[v]["jurisdiction"] and (u, v) not in explicit_edge_set
    )
    assert remaining_homonymies == 0, f"Expected 0 homonymy edges in decontaminated graph, found {remaining_homonymies}"

    # Summarize all layers
    sum_l2_raw, pr_raw = summarize_graph("L2_raw", all_nodes, adj_l2_raw, w_l2_raw, docs_by_accn, identity)
    sum_l2_dec, pr_dec = summarize_graph(
        "L2_decontaminated_all_realms", all_nodes, adj_l2_decontam, w_l2_decontam, docs_by_accn, identity
    )
    sum_l2_disj, _ = summarize_graph(
        "L2_strict_disjoint_realms", all_nodes, adj_l2_disjoint, w_l2_disjoint, docs_by_accn, identity
    )
    sum_l2_dk, pr_dk = summarize_graph(
        "L2_metropolitan_DK", dk_nodes, adj_l2_dk, w_l2_dk, docs_by_accn, identity
    )
    sum_l2_dk_noart, pr_dk_noart = summarize_graph(
        "L2_metropolitan_DK_no_artifact", dk_nodes, adj_l2_dk_noart, w_l2_dk_noart, docs_by_accn, identity
    )
    sum_l2_gl, _ = summarize_graph("L2_greenland_GL", gl_nodes, adj_l2_gl, w_l2_gl, docs_by_accn, identity)
    sum_l2_fo, _ = summarize_graph("L2_faroe_FO", fo_nodes, adj_l2_fo, w_l2_fo, docs_by_accn, identity)
    sum_l2_fo_nomis, _ = summarize_graph(
        "L2_faroe_FO_no_misattr", fo_nodes, adj_l2_fo_nomis, w_l2_fo_nomis, docs_by_accn, identity
    )
    sum_sub_raw, _ = summarize_graph(
        "Combined_substantive_raw", all_nodes, adj_sub_raw, w_sub_raw, docs_by_accn, identity
    )
    sum_sub_dk, _ = summarize_graph(
        "Combined_substantive_metropolitan_DK", dk_nodes, adj_sub_dk, w_sub_dk, docs_by_accn, identity
    )

    # Explicit non-trivial SCC audits for GL and FO (P0-01 and P2-01)
    gl_nontrivial_sccs = [sorted(c) for c in tarjan_scc(gl_nodes, adj_l2_gl) if len(c) >= 2]
    fo_nontrivial_sccs = [sorted(c) for c in tarjan_scc(fo_nodes, adj_l2_fo) if len(c) >= 2]
    fo_nomis_nontrivial_sccs = [sorted(c) for c in tarjan_scc(fo_nodes, adj_l2_fo_nomis) if len(c) >= 2]
    assert len(gl_nontrivial_sccs) == 0, f"Expected 0 GL SCCs after P0-01 fix, got {gl_nontrivial_sccs}"
    assert len(fo_nontrivial_sccs) == 1 and len(fo_nomis_nontrivial_sccs) == 1

    # Compute exact hub deltas (Raw L2 vs Metropolitan DK L2)
    raw_in_u = Counter()
    raw_in_w = Counter()
    for (u, v), w in w_l2_raw.items():
        raw_in_u[v] += 1
        raw_in_w[v] += w

    dk_in_u = Counter()
    dk_in_w = Counter()
    for (u, v), w in w_l2_dk.items():
        dk_in_u[v] += 1
        dk_in_w[v] += w

    hub_deltas = []
    for v, ct_w in cross_by_target_raw.most_common(20):
        rw_u, rw_w = raw_in_u[v], raw_in_w[v]
        du, dw = dk_in_u[v], dk_in_w[v]
        hub_deltas.append(
            {
                "accn": v,
                "jurisdiction": identity[v]["jurisdiction"],
                "shortName": docs_by_accn[v]["shortName"],
                "title": docs_by_accn[v].get("popularTitle") or docs_by_accn[v]["title"],
                "raw_unique_in": rw_u,
                "dk_unique_in": du,
                "delta_unique_in": du - rw_u,
                "raw_weighted_in": rw_w,
                "dk_weighted_in": dw,
                "delta_weighted_in": dw - rw_w,
                "weighted_change_pct": round(100.0 * (dw - rw_w) / rw_w, 2) if rw_w else 0.0,
                "raw_pagerank": round(pr_raw.get(v, 0.0), 6),
                "dk_pagerank": round(pr_dk.get(v, 0.0), 6),
            }
        )

    # Straffeloven exact check
    straff_accn = "A20250129429"
    straff_raw_w = raw_in_w[straff_accn]
    straff_dk_w = dk_in_w[straff_accn]
    straff_drop_w = straff_raw_w - straff_dk_w
    straff_drop_pct = round(100.0 * straff_drop_w / straff_raw_w, 2)

    # Exact reconciliation against Track 4's 2,839 figure
    t4_fp_total = sum(t4_only_fp_by_src.values())
    ours_fn_total = sum(ours_only_fn_by_pair.values())
    explicit_cross_total = sum(explicit_cross_by_cat.values())
    homonymy_total = resolved_count + recovered_self_ref_count + dropped_count
    our_cross_total = explicit_cross_total + homonymy_total
    assert t4_cross_total == 2839, f"Expected Track 4 baseline 2839, got {t4_cross_total}"
    assert t4_cross_total - t4_fp_total + ours_fn_total == our_cross_total
    assert sum(cross_by_dir.values()) == our_cross_total

    # Group t4_only_fp by source instrument for transparent audit
    fp_by_src_doc = Counter()
    for (u, _v), w in t4_only_fp_by_src.items():
        fp_by_src_doc[u] += w
    fp_items = [
        {
            "accn": u,
            "shortName": docs_by_accn[u]["shortName"],
            "title": docs_by_accn[u]["title"],
            "our_jurisdiction": identity[u]["jurisdiction"],
            "our_ruleId": identity[u]["ruleId"],
            "citations_restored_to_DK": w,
        }
        for u, w in fp_by_src_doc.most_common()
    ]

    fn_items = [
        {
            "src_accn": u,
            "src_jur": ju,
            "src_ruleId": identity[u]["ruleId"],
            "src_title": docs_by_accn[u]["title"],
            "dst_accn": v,
            "dst_jur": jv,
            "dst_title": docs_by_accn[v].get("popularTitle") or docs_by_accn[v]["title"],
            "citations_newly_caught": w,
        }
        for (ju, jv, u, v), w in ours_only_fn_by_pair.most_common()
    ]

    reconciliation = {
        "track4_audit_cross_territorial_total": t4_cross_total,
        "both_flagged_core_overlap": both_flagged_total,
        "minus_track4_false_positives_DK_acts_mentioning_GL_FO": t4_fp_total,
        "minus_track4_false_positive_source_instruments": len(fp_by_src_doc),
        "plus_newly_caught_hidden_GL_FO_and_GL_FO_cross_citations": ours_fn_total,
        "plus_newly_caught_edges": len(ours_only_fn_by_pair),
        "our_formal_partition_cross_jurisdiction_total": our_cross_total,
        "identity_check": f"{t4_cross_total} - {t4_fp_total} + {ours_fn_total} == {our_cross_total}",
        "exact_match": (t4_cross_total - t4_fp_total + ours_fn_total) == our_cross_total,
        "breakdown_by_realm_pair": {f"{k[0]}->{k[1]}": v for k, v in sorted(cross_by_dir.items())},
        "cross_realm_taxonomy": {
            "explicit_cross_realm_references_total": explicit_cross_total,
            "explicit_cross_realm_by_category": dict(sorted(explicit_cross_by_cat.items())),
            "homonymy_collisions_total": homonymy_total,
            "homonymy_by_realm_pair": {f"{k[0]}->{k[1]}": v for k, v in sorted(homonymy_by_dir.items())},
        },
        "disposition": {
            "explicit_cross_realm_preserved_in_all_realms_excluded_from_intra_realm": explicit_cross_total,
            "resolved_to_same_jurisdiction_target": resolved_count,
            "resolved_target_para_exists_count": resolved_para_ok,
            "resolved_target_para_exists_pct": round(100.0 * resolved_para_ok / max(1, resolved_count), 2),
            "recovered_internal_self_ref_no_external_edge": recovered_self_ref_count,
            "dropped_no_same_jurisdiction_target_in_corpus": dropped_count,
            "remaining_homonymy_edges_in_decontaminated_all_realms": remaining_homonymies,
            "remaining_cross_jurisdiction_edges_in_strict_disjoint": remaining_cross_disjoint,
        },
        "track4_false_positives_restored_to_DK": fp_items,
        "newly_caught_cross_jurisdiction_edges": fn_items,
    }

    # Build top resolved, explicit cross-realm, self-ref, failed targetPara & dropped logs
    audit_log = {
        "generated_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "reconciliation_vs_track4_2839": reconciliation,
        "explicit_cross_realm_references": [
            {
                "category": cat,
                "src_jur": ju,
                "dst_jur": jv,
                "src_accn": u,
                "src_title": docs_by_accn[u]["title"],
                "dst_accn": v,
                "dst_title": docs_by_accn[v].get("popularTitle") or docs_by_accn[v]["title"],
                "phrase": ph,
                "citations_preserved": cnt,
            }
            for (cat, ju, jv, u, v, ph), cnt in explicit_cross_pairs.most_common()
        ],
        "recovered_internal_self_references": recovered_self_refs_log,
        "re_resolved_target_para_mismatch_audit": {
            "total_mismatches": sum(failed_tp_audit.values()),
            "by_category": dict(
                sorted(
                    Counter(cat for (cat, *_rest), cnt in failed_tp_audit.items() for _ in range(cnt)).items()
                )
            ),
            "items": [
                {
                    "category": cat,
                    "realm": ju,
                    "src_accn": u,
                    "new_target_accn": nv,
                    "new_target_title": docs_by_accn[nv].get("popularTitle") or docs_by_accn[nv]["title"],
                    "new_target_para_count": len(docs_by_accn[nv].get("paras", {})),
                    "phrase": ph,
                    "targetPara": tp,
                    "count": cnt,
                }
                for (cat, ju, u, nv, ph, tp), cnt in failed_tp_audit.most_common()
            ],
        },
        "non_metropolitan_scc_audit": {
            "L2_greenland_GL_nontrivial_sccs": gl_nontrivial_sccs,
            "L2_faroe_FO_nontrivial_sccs": fo_nontrivial_sccs,
            "L2_faroe_FO_no_misattr_nontrivial_sccs": fo_nomis_nontrivial_sccs,
            "faroese_scc_cycle05_misattribution_note": (
                "B20230093805 § 8, stk. 2 -> B20230093605 (targetPara='10', x2) inherits the upstream "
                "CYCLE-05 parser bug (B20230093605 has only §§ 1-6). Removing those 2 citations still "
                "preserves the genuine document-level 3-order SCC via B20230093805 § 8, stk. 2 -> "
                "B20230093605 § 4 and § 6."
            ),
        },
        "top_resolved_same_realm_remappings": [
            {
                "realm": ju,
                "old_target_accn": old_v,
                "old_target_title": docs_by_accn[old_v].get("popularTitle") or docs_by_accn[old_v]["title"],
                "new_target_accn": new_v,
                "new_target_title": docs_by_accn[new_v].get("popularTitle") or docs_by_accn[new_v]["title"],
                "citations_resolved": cnt,
            }
            for (ju, old_v, new_v), cnt in resolved_remappings.most_common(40)
        ],
        "top_dropped_cross_realm_edges": [
            {
                "src_jur": ju,
                "dst_jur": jv,
                "src_accn": u,
                "src_title": docs_by_accn[u]["title"],
                "dst_accn": v,
                "dst_title": docs_by_accn[v].get("popularTitle") or docs_by_accn[v]["title"],
                "citations_dropped": cnt,
            }
            for (ju, jv, u, v), cnt in dropped_pairs.most_common(50)
        ],
    }

    metrics = {
        "generated_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "runtime_seconds": round(time.time() - t0, 3),
        "partition_sizes": {"DK": len(dk_nodes), "GL": len(gl_nodes), "FO": len(fo_nodes), "total": len(all_nodes)},
        "straffeloven_falsifier_check": {
            "accn": straff_accn,
            "raw_unique_in": raw_in_u[straff_accn],
            "dk_unique_in": dk_in_u[straff_accn],
            "raw_weighted_in": straff_raw_w,
            "dk_weighted_in": straff_dk_w,
            "eliminated_weighted_citations": straff_drop_w,
            "weighted_drop_pct": straff_drop_pct,
            "target_range_pct": [18.3, 20.3],
            "within_target_19_3_pm_1": 18.3 <= straff_drop_pct <= 20.3,
        },
        "layers": {
            "L2_raw": sum_l2_raw,
            "L2_decontaminated_all_realms": sum_l2_dec,
            "L2_strict_disjoint_realms": sum_l2_disj,
            "L2_metropolitan_DK": sum_l2_dk,
            "L2_metropolitan_DK_no_artifact": sum_l2_dk_noart,
            "L2_greenland_GL": sum_l2_gl,
            "L2_faroe_FO": sum_l2_fo,
            "L2_faroe_FO_no_misattr": sum_l2_fo_nomis,
            "Combined_substantive_raw": sum_sub_raw,
            "Combined_substantive_metropolitan_DK": sum_sub_dk,
        },
        "non_metropolitan_scc_audit": audit_log["non_metropolitan_scc_audit"],
        "top_20_affected_hub_deltas": hub_deltas,
        "reconciliation_summary": {
            k: v
            for k, v in reconciliation.items()
            if k not in ("track4_false_positives_restored_to_DK", "newly_caught_cross_jurisdiction_edges")
        },
    }

    out_metrics = BUILD_DIR / "decontaminated_graph_metrics.json"
    out_audit = BUILD_DIR / "cross_jurisdiction_audit.json"
    out_metrics.write_text(json.dumps(metrics, ensure_ascii=False, indent=2), encoding="utf-8")
    out_audit.write_text(json.dumps(audit_log, ensure_ascii=False, indent=2), encoding="utf-8")

    print(f"Decontamination complete in {time.time() - t0:.2f}s:")
    print(f"  L2_raw            : edges={sum_l2_raw['unique_directed_edges']}, inst={sum_l2_raw['total_edge_instances']}, SCCs={sum_l2_raw['scc_nontrivial_count']}, Core={sum_l2_raw['largest_scc_size']}")
    print(f"  L2_decontam (all) : edges={sum_l2_dec['unique_directed_edges']}, inst={sum_l2_dec['total_edge_instances']}, SCCs={sum_l2_dec['scc_nontrivial_count']}, Core={sum_l2_dec['largest_scc_size']}")
    print(f"  L2_disjoint (all) : edges={sum_l2_disj['unique_directed_edges']}, inst={sum_l2_disj['total_edge_instances']}, SCCs={sum_l2_disj['scc_nontrivial_count']}, Core={sum_l2_disj['largest_scc_size']}")
    print(f"  L2_metro_DK       : edges={sum_l2_dk['unique_directed_edges']}, inst={sum_l2_dk['total_edge_instances']}, SCCs={sum_l2_dk['scc_nontrivial_count']}, Core={sum_l2_dk['largest_scc_size']}")
    print(f"  L2_metro_DK_noart : edges={sum_l2_dk_noart['unique_directed_edges']}, inst={sum_l2_dk_noart['total_edge_instances']}, SCCs={sum_l2_dk_noart['scc_nontrivial_count']}, Core={sum_l2_dk_noart['largest_scc_size']}")
    print(f"  L2_greenland_GL   : edges={sum_l2_gl['unique_directed_edges']}, inst={sum_l2_gl['total_edge_instances']}, SCCs={sum_l2_gl['scc_nontrivial_count']}, Core={sum_l2_gl['largest_scc_size']}")
    print(f"  L2_faroe_FO       : edges={sum_l2_fo['unique_directed_edges']}, inst={sum_l2_fo['total_edge_instances']}, SCCs={sum_l2_fo['scc_nontrivial_count']}, Core={sum_l2_fo['largest_scc_size']}")
    print(f"  L2_faroe_FO_nomis : edges={sum_l2_fo_nomis['unique_directed_edges']}, inst={sum_l2_fo_nomis['total_edge_instances']}, SCCs={sum_l2_fo_nomis['scc_nontrivial_count']}, Core={sum_l2_fo_nomis['largest_scc_size']}")
    print(f"  Reconciliation    : {reconciliation['identity_check']} (explicit={explicit_cross_total}, resolved={resolved_count}, self_ref={recovered_self_ref_count}, dropped={dropped_count}, para_ok={resolved_para_ok}/{resolved_count})")
    print(f"  Straffeloven      : {straff_raw_w} -> {straff_dk_w} (-{straff_drop_w}, -{straff_drop_pct}%)")
    return metrics


if __name__ == "__main__":
    run_decontamination()
