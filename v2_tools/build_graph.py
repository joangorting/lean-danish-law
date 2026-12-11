#!/usr/bin/env python3
"""
Track 4 (Phase C — Remediated) — Full Directed Cross-Reference Graph & Complexity Metrics
for all 10,142 in-force Danish legal instruments (Retsinformation Tier-2 corpus).

Strictly separates:
  - Layer 1 (Official XML <Meta><Ref_Accn>): concerns, change, excepted
  - Layer 2 (Deterministic body-text extRefs): raw vs. artifact-cleaned vs. territory+artifact-cleaned
  - Combined Substantive Graph (Layer 1 concerns + Layer 2 extRefs): raw vs. cleaned

Remediates every Phase B audit finding:
  - P0-01: Attaches exact PageRank (L2 & Combined, raw & cleaned) directly to hub entries and full top-hub lookup.
  - P0-02: Quantifies and filters Faroe Islands / Greenland <-> DK-proper territorial homonymy (2,839 instances / 4.14%).
  - P1-01: Excludes verified parser artifact EXCLUDED-ARTIFACT-01 (A20240028029 -> B20260011205) on cleaned layers.
  - P1-02: Documents semantic drift / homonymy caveats on CYCLE-04, condensation chain, and L1 repeal-order chain.
  - P1-05: Passes true edge weight maps into extract_small_cycles() (eliminating the cap-at-8 truncation bug).
  - P1-06: Flags & removes verified parser-misattributed internal citations in CYCLE-05 and SCC #11.

Zero external network calls. Reads only:
  - data/parsed_tier2.json
  - data/xml_cache/*.xml
  - data/html_fallback/*.json

Writes only inside results/v2/.
"""
from __future__ import annotations

import json
import math
import os
import re
import statistics
import time
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict, deque
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import common

ROOT = common.REPO_ROOT
PARSED_PATH = common.PARSED_TIER2_PATH
XML_DIR = common.XML_CACHE_DIR
HTML_DIR = common.HTML_FALLBACK_DIR
OUT_DIR = common.RESULTS_V2_DIR

RE_TERRITORIAL_TITLE = re.compile(r"færø|grønl", re.I)

# Verified parser artifact edge (EXCLUDED-ARTIFACT-01: historical 2018 order mapped to 2026 successor)
EXCLUDED_ARTIFACT_EDGES: set[tuple[str, str]] = {
    ("A20240028029", "B20260011205"),
}

# Verified parser-misattributed internal citations (P1-06):
# Each tuple is (src_accn, dst_accn, site, targetPara) confirmed in raw XML to be an internal ref
# to src_accn mistakenly attached to dst_accn by the upstream Tier-2 parser.
VERIFIED_PARSER_MISATTRIBUTIONS: set[tuple[str, str, str, str]] = {
    ("B20230112905", "B20170007205", "§ 8, stk. 2", "10"),  # internal § 10, stk. 1 & 2 of B20230112905
    ("B20260071805", "B20260073105", "§ 134, stk. 1", "16"),  # internal § 16 of B20260071805
    ("B20260071805", "B20260073105", "§ 134, stk. 1", "37"),  # internal § 37 of B20260071805
    ("B20260071805", "B20260073105", "§ 135, stk. 1", "16"),  # internal § 16 of B20260071805
    ("B20260071805", "B20260073105", "§ 135, stk. 1", "37"),  # internal § 37 of B20260071805
}


def is_parser_misattribution(u: str, v: str, e: dict) -> bool:
    return (u, v, e.get("site", ""), e.get("targetPara", "")) in VERIFIED_PARSER_MISATTRIBUTIONS


def parse_xml_meta(xml_path: Path) -> dict:
    """Fast-parse only the <Meta> block of a Lex Dania XML file."""
    with open(xml_path, "rb") as f:
        chunk = f.read(32768)
    idx_end = chunk.find(b"</Meta>")
    if idx_end != -1:
        idx_start = chunk.find(b"<Meta>")
        if idx_start != -1:
            meta = ET.fromstring(chunk[idx_start : idx_end + 7])
        else:
            meta = ET.parse(xml_path).getroot().find("Meta")
    else:
        meta = ET.parse(xml_path).getroot().find("Meta")

    if meta is None:
        return {}

    ref_dates: dict[str, str] = {}
    ref_texts: dict[str, str] = {}
    for el in meta.findall("Ref_Af"):
        rid = el.attrib.get("REFid", "")
        if rid and el.text:
            ref_dates[rid] = el.text.strip()
    for el in meta.findall("Ref_Text"):
        rid = el.attrib.get("REFid", "")
        if rid and el.text:
            ref_texts[rid] = " ".join(el.text.split())

    meta_edges = []
    seen = set()
    for el in meta.findall("Ref_Accn"):
        rid = el.attrib.get("REFid", "")
        accn = (el.text or "").strip()
        if accn and (rid, accn) not in seen:
            seen.add((rid, accn))
            kind = re.sub(r"_\d+$", "", rid) if rid else "ref"
            meta_edges.append({
                "refId": rid,
                "kind": kind,
                "targetAccn": accn,
                "refDate": ref_dates.get(rid, ""),
                "refText": ref_texts.get(rid, ""),
            })

    eu_refs = [
        (el.text or "").strip()
        for el in meta.findall("EuReferences")
        if (el.text or "").strip()
    ]
    year_str = (meta.findtext("Year") or "").strip()
    year = int(year_str) if year_str.isdigit() else None

    change_dates = [e["refDate"] for e in meta_edges if e["kind"] == "change" and e["refDate"]]
    last_change_date = max(change_dates) if change_dates else None

    return {
        "year": year,
        "diesSigni": (meta.findtext("DiesSigni") or "").strip(),
        "diesEdicti": (meta.findtext("DiesEdicti") or "").strip(),
        "status": (meta.findtext("Status") or "").strip(),
        "number": (meta.findtext("Number") or "").strip(),
        "ministryXml": (meta.findtext("Ministry") or "").strip(),
        "adminAuthority": (meta.findtext("AdministrativeAuthority") or "").strip(),
        "euReferences": eu_refs,
        "changeCount": sum(1 for e in meta_edges if e["kind"] == "change"),
        "lastChangeDate": last_change_date,
        "metaEdgesXml": meta_edges,
    }


def tarjan_scc(nodes: list[str], adj: dict[str, set[str]]) -> list[list[str]]:
    """Iterative Tarjan's Strongly Connected Components algorithm."""
    index_counter = 0
    indices: dict[str, int] = {}
    lowlink: dict[str, int] = {}
    on_stack: set[str] = set()
    stack: list[str] = []
    sccs: list[list[str]] = []

    for start in sorted(nodes):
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
                    comp.sort()
                    sccs.append(comp)
                if call_stack:
                    parent = call_stack[-1][0]
                    if lowlink[v] < lowlink[parent]:
                        lowlink[parent] = lowlink[v]
    sccs.sort(key=lambda c: c[0])
    return sccs


def weakly_connected_components(nodes: list[str], adj: dict[str, set[str]]) -> list[list[str]]:
    undir: dict[str, set[str]] = defaultdict(set)
    for u, nbrs in adj.items():
        for v in nbrs:
            undir[u].add(v)
            undir[v].add(u)
    visited: set[str] = set()
    comps: list[list[str]] = []
    for n in sorted(nodes):
        if n in visited:
            continue
        comp = []
        q = deque([n])
        visited.add(n)
        while q:
            u = q.popleft()
            comp.append(u)
            for w in sorted(undir.get(u, ())):
                if w not in visited:
                    visited.add(w)
                    q.append(w)
        comp.sort()
        comps.append(comp)
    comps.sort(key=lambda c: (-len(c), c[0]))
    return comps


def compute_pagerank(nodes: list[str], adj: dict[str, set[str]], damping: float = 0.85, max_iter: int = 150, tol: float = 1e-10) -> dict[str, float]:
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


def condensation_longest_path(sccs: list[list[str]], adj: dict[str, set[str]], start_filter: set[str] | None = None):
    """Exact longest path in the condensation DAG (each edge crosses between distinct SCCs)."""
    comp_of: dict[str, int] = {}
    for cid, comp in enumerate(sccs):
        for u in comp:
            comp_of[u] = cid

    dag_adj: dict[int, set[int]] = defaultdict(set)
    in_deg = [0] * len(sccs)
    for u, nbrs in adj.items():
        cu = comp_of[u]
        for v in nbrs:
            cv = comp_of[v]
            if cu != cv and cv not in dag_adj[cu]:
                dag_adj[cu].add(cv)
                in_deg[cv] += 1

    # Topological sort (Kahn) — canonical sorted traversal for determinism across PYTHONHASHSEED
    q = deque([i for i in range(len(sccs)) if in_deg[i] == 0])
    topo = []
    while q:
        c = q.popleft()
        topo.append(c)
        for nxt in sorted(dag_adj[c]):
            in_deg[nxt] -= 1
            if in_deg[nxt] == 0:
                q.append(nxt)

    # DP for longest path FROM each component (bottom-up in reverse topo)
    dist = [0] * len(sccs)
    nxt_best = [-1] * len(sccs)
    for c in reversed(topo):
        best_d = 0
        best_n = -1
        for nxt in sorted(dag_adj[c]):
            if dist[nxt] + 1 > best_d:
                best_d = dist[nxt] + 1
                best_n = nxt
        dist[c] = best_d
        nxt_best[c] = best_n

    # Find best starting component with deterministic tie-breaking
    eligible_comps = set(range(len(sccs)))
    if start_filter is not None:
        eligible_comps = {comp_of[u] for u in start_filter if u in comp_of}

    best_c = min(eligible_comps, key=lambda c: (-dist[c], sccs[c][0])) if eligible_comps else -1
    comp_path = []
    cur = best_c
    while cur != -1:
        comp_path.append(cur)
        cur = nxt_best[cur]

    # Reconstruct a concrete node path matching comp_path
    node_path = []
    if comp_path:
        # Pick representative node in each component that actually has an edge to next component
        comp_sets = [set(sccs[c]) for c in comp_path]
        # Start with a node in comp_path[0] (preferring start_filter) that reaches comp_path[1]
        for i in range(len(comp_path)):
            c_nodes = sorted(sccs[comp_path[i]])
            if i == 0 and start_filter is not None:
                c_nodes = [u for u in c_nodes if u in start_filter]
            if i == 0:
                if len(comp_path) == 1:
                    node_path.append(c_nodes[0])
                else:
                    # Prefer node with direct edge into comp_sets[1]
                    chosen = None
                    for u in c_nodes:
                        if adj.get(u, set()) & comp_sets[1]:
                            chosen = u
                            break
                    node_path.append(chosen or c_nodes[0])
            else:
                prev = node_path[-1]
                direct = sorted(adj.get(prev, set()) & comp_sets[i])
                if i + 1 < len(comp_path):
                    # Try to find a direct neighbor (or shortest path within SCC) that has edge to comp_sets[i+1]
                    direct_to_next = [u for u in direct if adj.get(u, set()) & comp_sets[i + 1]]
                    if direct_to_next:
                        node_path.append(direct_to_next[0])
                    elif direct:
                        # BFS inside SCC from direct[0] to any node with edge into comp_sets[i+1]
                        targets = {u for u in comp_sets[i] if adj.get(u, set()) & comp_sets[i + 1]}
                        q_scc = deque([(direct[0], [direct[0]])])
                        vis = {direct[0]}
                        found = None
                        while q_scc:
                            cur_u, p = q_scc.popleft()
                            if cur_u in targets:
                                found = p
                                break
                            for w in sorted(adj.get(cur_u, set()) & comp_sets[i]):
                                if w not in vis:
                                    vis.add(w)
                                    q_scc.append((w, p + [w]))
                        if found:
                            node_path.extend(found)
                        else:
                            node_path.append(direct[0])
                    else:
                        node_path.append(sccs[comp_path[i]][0])
                else:
                    node_path.append(direct[0] if direct else sccs[comp_path[i]][0])

    # Also return top 10 distinct starting-node condensation paths
    top_starts = sorted(eligible_comps, key=lambda c: dist[c], reverse=True)[:10]
    top_chains = []
    for sc in top_starts:
        if dist[sc] == 0:
            continue
        cp = []
        cur = sc
        while cur != -1:
            cp.append(cur)
            cur = nxt_best[cur]
        top_chains.append({
            "condensation_edges": dist[sc],
            "condensation_nodes": len(cp),
            "scc_sizes": [len(sccs[c]) for c in cp],
            "sample_start_accn": sorted([u for u in sccs[sc] if (start_filter is None or u in start_filter)])[0],
        })

    return {
        "max_condensation_edges": dist[best_c] if best_c != -1 else 0,
        "max_condensation_sccs": len(comp_path),
        "concrete_path_accns": node_path,
        "concrete_path_edges": max(0, len(node_path) - 1),
        "scc_sizes_along_path": [len(sccs[c]) for c in comp_path],
        "top_10_condensation_starts": top_chains,
    }


def find_longest_strict_acyclic_chain(sccs: list[list[str]], adj: dict[str, set[str]], start_filter: set[str] | None = None):
    """Exact longest directed path restricted strictly to singleton SCCs (zero cycle nodes)."""
    singleton_nodes = {comp[0] for comp in sccs if len(comp) == 1}
    sub_adj = {u: (adj.get(u, set()) & singleton_nodes) for u in singleton_nodes}
    in_deg = {u: 0 for u in singleton_nodes}
    for u, nbrs in sub_adj.items():
        for v in nbrs:
            in_deg[v] += 1
    q = deque([u for u, d in in_deg.items() if d == 0])
    topo = []
    while q:
        u = q.popleft()
        topo.append(u)
        for v in sub_adj[u]:
            in_deg[v] -= 1
            if in_deg[v] == 0:
                q.append(v)

    dist = {u: 0 for u in singleton_nodes}
    nxt_best: dict[str, str | None] = {u: None for u in singleton_nodes}
    for u in reversed(topo):
        bd = 0
        bn = None
        for v in sorted(sub_adj[u]):
            if dist[v] + 1 > bd:
                bd = dist[v] + 1
                bn = v
        dist[u] = bd
        nxt_best[u] = bn

    eligible = singleton_nodes if start_filter is None else (singleton_nodes & start_filter)
    if not eligible:
        return {"max_edges": 0, "path": [], "top_chains": []}

    top_starts = sorted(eligible, key=lambda u: (dist[u], u), reverse=True)[:15]
    top_chains = []
    for st in top_starts:
        if dist[st] == 0:
            continue
        p = []
        cur = st
        while cur is not None:
            p.append(cur)
            cur = nxt_best[cur]
        top_chains.append({"edges": len(p) - 1, "nodes": len(p), "path": p})

    best_path = top_chains[0]["path"] if top_chains else []
    return {
        "max_edges": max(0, len(best_path) - 1),
        "path": best_path,
        "top_chains": top_chains[:10],
    }


def bfs_comprehension_metrics(sources: list[str], adj: dict[str, set[str]], doc_info: dict[str, dict]):
    """For each source instrument (e.g. BEKH), compute:
    - direct out-degree
    - transitive reachable set size (regulatory comprehension footprint)
    - max shortest-path hop depth (comprehension depth)
    """
    reach_counts = []
    max_depths = []
    top_by_reach = []
    top_by_depth = []
    per_doc = {}

    for s in sources:
        dist = {s: 0}
        q = deque([s])
        furthest_node = s
        max_d = 0
        while q:
            u = q.popleft()
            du = dist[u]
            for v in adj.get(u, ()):
                if v not in dist:
                    dist[v] = du + 1
                    if du + 1 > max_d:
                        max_d = du + 1
                        furthest_node = v
                    q.append(v)
        reach = len(dist) - 1
        reach_counts.append(reach)
        max_depths.append(max_d)
        per_doc[s] = (reach, max_d, furthest_node)
        top_by_reach.append((reach, max_d, s))
        top_by_depth.append((max_d, reach, s, furthest_node))

    top_by_reach.sort(reverse=True)
    top_by_depth.sort(reverse=True)

    def summarize(vals: list[int]) -> dict:
        if not vals:
            return {}
        sv = sorted(vals)
        n = len(sv)
        nz = [x for x in sv if x > 0]
        return {
            "n": n,
            "nonzero_count": len(nz),
            "min": sv[0],
            "median": statistics.median(sv),
            "mean": round(sum(sv) / n, 3),
            "p90": sv[int(0.90 * (n - 1))],
            "p95": sv[int(0.95 * (n - 1))],
            "p99": sv[int(0.99 * (n - 1))],
            "max": sv[-1],
            "nonzero_median": statistics.median(nz) if nz else 0,
            "nonzero_mean": round(sum(nz) / len(nz), 3) if nz else 0,
        }

    # Reconstruct actual shortest paths for top 10 deepest
    deepest_examples = []
    for max_d, reach, s, target in top_by_depth[:15]:
        if max_d == 0:
            continue
        # BFS with parent pointers
        parent = {s: None}
        q = deque([s])
        while q:
            u = q.popleft()
            if u == target:
                break
            for v in sorted(adj.get(u, ())):
                if v not in parent:
                    parent[v] = u
                    q.append(v)
        path = []
        cur = target
        while cur is not None:
            path.append(cur)
            cur = parent.get(cur)
        path.reverse()
        deepest_examples.append({
            "start_accn": s,
            "start_shortName": doc_info[s]["shortName"],
            "start_title": doc_info[s]["title"],
            "start_docType": doc_info[s]["docType"],
            "shortest_path_hops": max_d,
            "transitive_reach_instruments": reach,
            "shortest_path": [
                {
                    "accn": x,
                    "docType": doc_info[x]["docType"],
                    "shortName": doc_info[x]["shortName"],
                    "title": doc_info[x]["title"],
                    "popularTitle": doc_info[x]["popularTitle"],
                }
                for x in path
            ],
        })

    widest_examples = [
        {
            "accn": s,
            "docType": doc_info[s]["docType"],
            "shortName": doc_info[s]["shortName"],
            "title": doc_info[s]["title"],
            "ressort": doc_info[s]["ressort"],
            "direct_out_degree": len(adj.get(s, ())),
            "transitive_reach_instruments": reach,
            "max_shortest_path_hops": max_d,
        }
        for reach, max_d, s in top_by_reach[:20]
    ]

    return {
        "transitive_reach_summary": summarize(reach_counts),
        "max_hop_depth_summary": summarize(max_depths),
        "depth_histogram": dict(sorted(Counter(max_depths).items())),
        "top_20_widest_comprehension_footprint": widest_examples,
        "top_15_deepest_shortest_path_chains": deepest_examples,
        "_per_doc": per_doc,
    }


def extract_small_cycles(
    sccs: list[list[str]],
    adj: dict[str, set[str]],
    weights: dict[tuple[str, str], int],
    doc_info: dict[str, dict],
    edge_evidence: dict[tuple[str, str], list[dict]],
):
    """Extract all non-trivial SCCs, all 2-cycles, and notable 3-cycles / cross-tier cycles."""
    nontrivial = [sorted(c) for c in sccs if len(c) >= 2]
    nontrivial.sort(key=len, reverse=True)

    # All mutual 2-cycles (u <-> v, u < v)
    two_cycles = []
    for u, nbrs in adj.items():
        for v in nbrs:
            if u < v and u in adj.get(v, ()):
                two_cycles.append((u, v))
    two_cycles.sort()

    # For small SCCs (2 <= len <= 12), record full details
    small_scc_details = []
    for comp in nontrivial:
        if len(comp) <= 12:
            cset = set(comp)
            internal_edges = []
            for u in comp:
                for v in sorted(adj.get(u, set()) & cset):
                    ev = edge_evidence.get((u, v), [])
                    true_w = weights.get((u, v), len(ev))
                    internal_edges.append({
                        "src": u,
                        "dst": v,
                        "weight": true_w,
                        "samples": ev[:3],
                    })
            small_scc_details.append({
                "size": len(comp),
                "docTypes": dict(Counter(doc_info[u]["docType"] for u in comp)),
                "ressorts": dict(Counter(doc_info[u]["ressort"] for u in comp)),
                "nodes": [
                    {
                        "accn": u,
                        "docType": doc_info[u]["docType"],
                        "shortName": doc_info[u]["shortName"],
                        "title": doc_info[u]["title"],
                        "popularTitle": doc_info[u]["popularTitle"],
                        "ressort": doc_info[u]["ressort"],
                    }
                    for u in comp
                ],
                "internal_edges": internal_edges,
            })

    # Find cross-tier cycles (involving both primary act LOVH/LBKH and executive order BEKH/ANDH)
    cross_tier_2 = []
    for u, v in two_cycles:
        dt_u, dt_v = doc_info[u]["docType"], doc_info[v]["docType"]
        prim = {"LOVH", "LBKH"}
        if (dt_u in prim) != (dt_v in prim):
            cross_tier_2.append((u, v))

    # Find shortest cycles through any BEKH inside any large SCC, and 3-cycles inside large SCCs
    cross_tier_short_cycles = []
    for comp in nontrivial:
        cset = set(comp)
        beks_in_comp = [u for u in comp if doc_info[u]["docType"] in ("BEKH", "ANDH", "DSKH")]
        prims_in_comp = [u for u in comp if doc_info[u]["docType"] in ("LOVH", "LBKH")]
        if beks_in_comp and prims_in_comp:
            for b in beks_in_comp:
                # Shortest cycle starting at b passing through at least one primary act
                q = deque([(b, [b], False)])
                vis = {(b, False)}
                while q:
                    cur, path, seen_p = q.popleft()
                    if len(path) > 5:
                        continue
                    for nxt in sorted(adj.get(cur, set()) & cset):
                        if nxt == b and seen_p:
                            cross_tier_short_cycles.append(path + [b])
                            q.clear()
                            break
                        sp2 = seen_p or (doc_info[nxt]["docType"] in ("LOVH", "LBKH"))
                        if nxt not in path and (nxt, sp2) not in vis:
                            vis.add((nxt, sp2))
                            q.append((nxt, path + [nxt], sp2))

    # Pure BEKH 2-cycles and 3-cycles
    bek_cycles = []
    for u, v in two_cycles:
        if doc_info[u]["docType"] == "BEKH" and doc_info[v]["docType"] == "BEKH":
            bek_cycles.append([u, v, u])

    return {
        "nontrivial_scc_count": len(nontrivial),
        "scc_size_distribution": dict(sorted(Counter(len(c) for c in nontrivial).items(), reverse=True)),
        "largest_scc_size": len(nontrivial[0]) if nontrivial else 0,
        "largest_scc_docTypes": dict(Counter(doc_info[u]["docType"] for u in nontrivial[0])) if nontrivial else {},
        "largest_scc_accns_top50_by_internal_deg": (
            sorted(
                nontrivial[0],
                key=lambda u: len(adj.get(u, set()) & set(nontrivial[0])),
                reverse=True,
            )[:50]
            if nontrivial
            else []
        ),
        "mutual_2_cycle_count": len(two_cycles),
        "cross_tier_2_cycles": cross_tier_2,
        "cross_tier_short_cycles": cross_tier_short_cycles[:25],
        "pure_bek_2_cycles": bek_cycles[:25],
        "small_sccs_size_2_to_12": small_scc_details,
    }


def summarize_layer(name: str, nodes: list[str], adj: dict[str, set[str]], weights: dict[tuple[str, str], int], doc_info: dict[str, dict]):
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
    wccs = weakly_connected_components(nodes, adj)
    nontrivial_wccs = [c for c in wccs if len(c) >= 2]

    def fmt_hub(accn: str, val: int, extra: dict | None = None) -> dict:
        di = doc_info[accn]
        d = {
            "accn": accn,
            "docType": di["docType"],
            "shortName": di["shortName"],
            "title": di["title"],
            "popularTitle": di["popularTitle"],
            "ressort": di["ressort"],
            "year": di["year"],
            "value": val,
        }
        if extra:
            d.update(extra)
        return d

    top_in = [
        fmt_hub(u, cnt, {"weighted_in": w_in[u], "out_degree": out_deg[u]})
        for u, cnt in in_deg.most_common(25)
    ]
    top_win = [
        fmt_hub(u, cnt, {"unique_in": in_deg[u], "out_degree": out_deg[u]})
        for u, cnt in w_in.most_common(25)
    ]
    top_out_all = [
        fmt_hub(u, cnt, {"weighted_out": w_out[u], "in_degree": in_deg[u]})
        for u, cnt in out_deg.most_common(25)
    ]
    top_out_primary = [
        fmt_hub(u, out_deg[u], {"weighted_out": w_out[u], "in_degree": in_deg[u]})
        for u in sorted(
            [x for x in nodes if doc_info[x]["docType"] in ("LOVH", "LBKH") and out_deg[x] > 0],
            key=lambda x: (out_deg[x], w_out[x]),
            reverse=True,
        )[:25]
    ]
    top_out_orders = [
        fmt_hub(u, out_deg[u], {"weighted_out": w_out[u], "in_degree": in_deg[u]})
        for u in sorted(
            [x for x in nodes if doc_info[x]["docType"] in ("BEKH", "ANDH", "DSKH") and out_deg[x] > 0],
            key=lambda x: (out_deg[x], w_out[x]),
            reverse=True,
        )[:25]
    ]

    return {
        "layer": name,
        "nodes_total": len(nodes),
        "active_nodes": active_nodes,
        "isolated_nodes": len(nodes) - active_nodes,
        "unique_directed_edges": total_edges,
        "total_edge_instances": total_instances,
        "density": round(total_edges / (len(nodes) * (len(nodes) - 1)), 8),
        "mutual_pairs_2cycles": mutual_pairs,
        "reciprocity": round((2 * mutual_pairs) / total_edges, 6) if total_edges else 0.0,
        "wcc_total": len(wccs),
        "wcc_nontrivial_count": len(nontrivial_wccs),
        "largest_wcc_size": len(wccs[0]) if wccs else 0,
        "scc_total": len(sccs),
        "scc_nontrivial_count": len(nontrivial_sccs),
        "largest_scc_size": max((len(c) for c in sccs), default=0),
        "scc_size_distribution": dict(sorted(Counter(len(c) for c in nontrivial_sccs).items(), reverse=True)),
        "top_25_in_degree_unique": top_in,
        "top_25_in_degree_weighted": top_win,
        "top_25_out_degree_all": top_out_all,
        "top_25_out_degree_primary_acts": top_out_primary,
        "top_25_out_degree_orders": top_out_orders,
    }, sccs


def compute_bowtie(nodes: list[str], adj: dict[str, set[str]], sccs: list[list[str]], doc_info: dict[str, dict]) -> dict:
    """Classic Broder et al. (2000) Bow-Tie decomposition around the largest SCC."""
    if not sccs:
        return {}
    largest = max(sccs, key=len)
    core = set(largest)
    if len(core) < 2:
        return {"core_size": len(core)}

    rev_adj: dict[str, set[str]] = defaultdict(set)
    for u, nbrs in adj.items():
        for v in nbrs:
            rev_adj[v].add(u)

    # OUT = reachable from CORE (excluding CORE)
    out_set: set[str] = set()
    q = deque(core)
    vis = set(core)
    while q:
        u = q.popleft()
        for v in adj.get(u, ()):
            if v not in vis:
                vis.add(v)
                out_set.add(v)
                q.append(v)

    # IN = can reach CORE (excluding CORE)
    in_set: set[str] = set()
    q = deque(core)
    vis_r = set(core)
    while q:
        u = q.popleft()
        for p in rev_adj.get(u, ()):
            if p not in vis_r:
                vis_r.add(p)
                in_set.add(p)
                q.append(p)

    # Active nodes not in CORE, IN, OUT are tendrils/tubes/disconnected components
    deg_pos = {u for u in nodes if adj.get(u) or rev_adj.get(u)}
    isolated = set(nodes) - deg_pos
    other_active = deg_pos - core - in_set - out_set

    def breakdown(s: set[str]) -> dict:
        return {
            "count": len(s),
            "pct_of_corpus": round(100.0 * len(s) / len(nodes), 2),
            "by_docType": dict(Counter(doc_info[u]["docType"] for u in s)),
        }

    return {
        "CORE_giant_scc": breakdown(core),
        "IN_feeds_into_core": breakdown(in_set),
        "OUT_cited_by_core_sinks": breakdown(out_set),
        "TENDRILS_AND_ISLANDS_active_outside_bowtie": breakdown(other_active),
        "ISOLATED_zero_degree": breakdown(isolated),
    }


def extract_exact_stk_quote(accn: str, site: str, phrase: str = "") -> str:
    """Read verbatim paragraph/stk text directly from data/xml_cache/{accn}.xml."""
    xp = XML_DIR / f"{accn}.xml"
    if not xp.exists():
        return "[XML FILE NOT FOUND]"
    root = ET.parse(xp).getroot()
    body = root.find("DokumentIndhold")
    if body is None:
        return "[NO XML DOKUMENTINDHOLD]"
    m = re.match(r"§\s*(\d+(?:\s*[a-z])?)(?:,\s*stk\.\s*(\d+))?", site, re.I)
    if not m:
        return "[UNPARSED SITE]"
    pnum = " ".join(m.group(1).strip().lower().split())
    snum = int(m.group(2)) if m.group(2) else 1
    parent_map = {c: p for p in body.iter() for c in p}
    excluded = {"Ikraft", "Bilag", "AendringNyTekst", "Aendring", "Nota"}
    full_txt = None
    for par in body.findall(".//Paragraf"):
        cur = par
        skip = False
        while cur in parent_map:
            cur = parent_map[cur]
            if cur.tag in excluded:
                skip = True
                break
        if skip:
            continue
        exp = par.find("Explicatus")
        et = " ".join("".join(exp.itertext()).split()).rstrip(".,:;") if exp is not None else ""
        em = re.match(r"^§§?\s*(\d+(?:\s*[a-z])?)$", et, re.I)
        if em and " ".join(em.group(1).lower().split()) == pnum:
            stks = par.findall("Stk")
            if not stks:
                full_txt = " ".join("".join(par.itertext()).split())
                break
            for idx, stk in enumerate(stks):
                se = stk.find("Explicatus")
                st = " ".join("".join(se.itertext()).split()) if se is not None else ""
                if idx == 0 and not st and snum == 1:
                    full_txt = " ".join("".join(stk.itertext()).split())
                    break
                sm = re.match(r"Stk\.\s*(\d+)", st, re.I)
                if sm and int(sm.group(1)) == snum:
                    full_txt = " ".join("".join(stk.itertext()).split())
                    break
            if full_txt:
                break
    if not full_txt:
        return "[PARA/STK NOT FOUND IN XML]"
    if phrase:
        idx = full_txt.lower().find(phrase.lower()[:24])
        if idx != -1:
            lo = max(0, idx - 140)
            hi = min(len(full_txt), idx + 240)
            return ("..." if lo > 0 else "") + full_txt[lo:hi] + ("..." if hi < len(full_txt) else "")
    return full_txt[:380]


def build_verified_circular_chains(
    docs_by_accn: dict[str, dict],
    doc_info: dict[str, dict],
    scc_details: dict,
    ev_l1_all: dict,
    artifact_impact: dict,
) -> dict:
    """Build circular_chains.json with verbatim raw-XML verification of 12 genuine cycles + caveats."""
    specs = [
        {
            "id": "CYCLE-01",
            "title": "4-Statute Ecclesiastical Governance Cycle (Folkekirken)",
            "layer": "L2_extRefs",
            "category": "isolated_statute_scc_size_4",
            "cycle_nodes": ["A20230042429", "A20160115629", "A20260067529", "A20200001229", "A20260067529", "A20230042429"],
            "topology_notation": "A20230042429 -> A20160115629 -> A20260067529 -> A20230042429 (3-cycle) plus A20260067529 <-> A20200001229 (2-cycle); A20260067529 is the shared articulation hub (no direct A20200001229 -> A20230042429 edge)",
            "simple_cycle_edges": [
                ("A20230042429", "A20160115629"),
                ("A20160115629", "A20260067529"),
                ("A20260067529", "A20200001229"),
                ("A20200001229", "A20260067529"),
                ("A20260067529", "A20230042429"),
            ],
            "paragraph_semantics_all_active": True,
            "semantic_drift_caveats": [],
            "note": "Self-contained 4-statute SCC outside the giant core: church finances, church buildings/cemeteries, parish councils (shared articulation hub A20260067529), and parish council elections mutually reference each other's statutory organs and funding.",
        },
        {
            "id": "CYCLE-02",
            "title": "Cross-Tier 4-Instrument Danish Welfare Life-Cycle Loop (Adoption -> Child -> Elder Care -> Pension -> Adoption)",
            "layer": "L2_extRefs",
            "category": "cross_tier_statute_order_loop",
            "cycle_nodes": ["B20240175505", "A20260064229", "A20240165130", "A20260097029", "B20240175505"],
            "simple_cycle_edges": [
                ("B20240175505", "A20260064229"),
                ("A20260064229", "A20240165130"),
                ("A20240165130", "A20260097029"),
                ("A20260097029", "B20240175505"),
            ],
            "paragraph_semantics_all_active": True,
            "semantic_drift_caveats": [
                "Minor statutory drafting nuance: A20260097029 § 26 m, stk. 1 cites § 1, nr. 2-6, 8 og 12 of B20240175505; in B20240175505 § 1, nr. 8 actually defines 'Afgiverland eller oprindelsesland' rather than an adoption category."
            ],
            "note": "Genuine cross-tier loop spanning executive order and three major welfare statutes: Lov om social pension § 26 m, stk. 1 directly cites specific numbered definitions (§ 1, nr. 2-6, 8 og 12) in Bekendtgørelse om adoption (B20240175505).",
        },
        {
            "id": "CYCLE-03",
            "title": "Cross-Tier 2-Instrument Statute <-> Executive Order Loop (Udlændingeloven <-> EU-opholdsbekendtgørelsen)",
            "layer": "L2_extRefs",
            "category": "cross_tier_statute_order_loop",
            "cycle_nodes": ["A20260095329", "B20200145705", "A20260095329"],
            "simple_cycle_edges": [
                ("A20260095329", "B20200145705"),
                ("B20200145705", "A20260095329"),
            ],
            "paragraph_semantics_all_active": True,
            "semantic_drift_caveats": [],
            "note": "Udlændingeloven (primary LBK) directly invokes specific paragraphs of EU-opholdsbekendtgørelsen (§ 29, stk. 1 / § 17, stk. 3), while EU-opholdsbekendtgørelsen is delegated under and cites Udlændingeloven 27 times.",
        },
        {
            "id": "CYCLE-04",
            "title": "Cross-Tier 4-Instrument Financial & Pension Tax Loop (Kontributionsprincippet -> Financial Reports -> Skattekontrol -> PAL -> Kontribution)",
            "layer": "L2_extRefs",
            "category": "cross_tier_statute_order_loop",
            "cycle_nodes": ["B20240140305", "B20250094305", "A20240001229", "A20230001229", "B20240140305"],
            "simple_cycle_edges": [
                ("B20240140305", "B20250094305"),
                ("B20250094305", "A20240001229"),
                ("A20240001229", "A20230001229"),
                ("A20230001229", "B20240140305"),
            ],
            "paragraph_semantics_all_active": False,
            "semantic_drift_caveats": [
                "STALE PRE-RENUMBERING DRIFT (Edge 1: B20240140305 § 2, stk. 4 -> B20250094305 §§ 84 og 86): B20240140305 § 2, stk. 4 cites §§ 84 og 86 for 'rettelse af væsentlige regnskabsmæssige fejl', whereas in B20250094305 § 84 governs employee pension obligations (firmapensionskasse) and § 86 governs current/deferred tax; material error correction moved to § 97.",
                "STALE PRE-RENUMBERING DRIFT (Edge 4: A20230001229 § 40, stk. 3 -> B20240140305 § 6, stk. 2): A20230001229 § 40, stk. 3 (a 2006-2008 index-bond transitional rule) cites § 6, stk. 2 for policyholder distribution, whereas B20240140305 § 6, stk. 2 governs equity's share notification to Finanstilsynet (group distribution is § 6, stk. 1).",
                "NON-EXISTENT TARGET PARAGRAPH (reverse direction): B20250094305 § 125, stk. 2 cites 'overgangsbestemmelserne i § 13 i bekendtgørelse om kontributionsprincippet', but § 13 does not exist in B20240140305."
            ],
            "note": "Document-level cycle is genuine, but raw-XML paragraph-level audit reveals TWO stale pre-renumbering drifts: B20240140305 § 2, stk. 4 cites B20250094305 §§ 84 og 86 (error correction moved to § 97), and A20230001229 § 40, stk. 3 cites B20240140305 § 6, stk. 2 (group distribution moved to § 6, stk. 1). In addition, B20250094305 § 125, stk. 2 cites non-existent § 13 of B20240140305.",
        },
        {
            "id": "CYCLE-05",
            "title": "3-Order Correctional Sanction SCC (Disciplinærstraf <-> Modregning & Konfiskation)",
            "layer": "L2_extRefs",
            "category": "isolated_order_scc_size_3",
            "cycle_nodes": ["B20230112905", "B20170007205", "B20230112905", "B20180086805", "B20230112905"],
            "simple_cycle_edges": [
                ("B20230112905", "B20170007205"),
                ("B20170007205", "B20230112905"),
                ("B20230112905", "B20180086805"),
                ("B20180086805", "B20230112905"),
            ],
            "paragraph_semantics_all_active": True,
            "semantic_drift_caveats": [
                "PARSER MISATTRIBUTION CLEANED (P1-06): On B20230112905 -> B20170007205, the upstream Tier-2 parser misattributed 2 internal refs (§ 10, stk. 1 and § 10, stk. 2 of B20230112905) to B20170007205 ('hvor dette fremgår af § 10, stk. 1, § 4 i modregningsbekendtgørelsen'). Excluded here: true verified citation count is 3 (raw parsed count: 5), all targeting § 4."
            ],
            "note": "Only 3-order pure-BEKH SCC in Danish law: Kriminalforsorgen's disciplinary penalty order and its set-off/confiscation orders mutually cross-reference each other's hearing/procedural rules (§ 4 and § 6 verified; 2 parser-misattributed internal § 10 refs on B20230112905 -> B20170007205 excluded).",
        },
        {
            "id": "CYCLE-06",
            "title": "Exact § 8 <-> § 8 Mirror Loop in Gas Safety Orders (Gasanlæg <-> Gasrørledninger)",
            "layer": "L2_extRefs",
            "category": "isolated_order_scc_size_2",
            "cycle_nodes": ["B20250170205", "B20250170305", "B20250170205"],
            "simple_cycle_edges": [
                ("B20250170205", "B20250170305"),
                ("B20250170305", "B20250170205"),
            ],
            "paragraph_semantics_all_active": True,
            "semantic_drift_caveats": [],
            "note": "Two companion orders signed the same day (17/12/2025) whose § 8 provisions symmetrically cross-reference each other's § 8 notification procedures.",
        },
        {
            "id": "CYCLE-07",
            "title": "Mutual Scope-Boundary Loop in Radiation Protection (Strålebeskyttelse <-> Radioaktive stoffer)",
            "layer": "L2_extRefs",
            "category": "isolated_order_scc_size_2",
            "cycle_nodes": ["B20250138405", "B20250138505", "B20250138405"],
            "simple_cycle_edges": [
                ("B20250138405", "B20250138505"),
                ("B20250138505", "B20250138405"),
            ],
            "paragraph_semantics_all_active": True,
            "semantic_drift_caveats": [],
            "note": "Companion orders signed 18/11/2025: § 1, stk. 5 of Strålebeskyttelsesbekendtgørelsen ties scope to § 7 of Radioaktivitetsbekendtgørelsen, while § 6, stk. 1 of Radioaktivitetsbekendtgørelsen defers back to § 1, stk. 5.",
        },
        {
            "id": "CYCLE-08",
            "title": "2-Statute Gambling Regulation & Tax Loop (Spilleloven <-> Spilleafgiftsloven)",
            "layer": "L2_extRefs",
            "category": "isolated_statute_scc_size_2",
            "cycle_nodes": ["A20250118229", "A20200120929", "A20250118229"],
            "simple_cycle_edges": [
                ("A20250118229", "A20200120929"),
                ("A20200120929", "A20250118229"),
            ],
            "paragraph_semantics_all_active": True,
            "semantic_drift_caveats": [],
            "note": "Spilleloven ties licensing fees to taxable gambling revenue defined in Spilleafgiftsloven (5 citations), while Spilleafgiftsloven imposes tax on licenses granted under Spilleloven (9 citations; P1-05 cap-at-8 bug fixed).",
        },
        {
            "id": "CYCLE-09",
            "title": "2-Statute Political Party Financing Loop (Partistøtteloven <-> Partiregnskabsloven)",
            "layer": "L2_extRefs",
            "category": "isolated_statute_scc_size_2",
            "cycle_nodes": ["A20250116529", "A20250110729", "A20250116529"],
            "simple_cycle_edges": [
                ("A20250116529", "A20250110729"),
                ("A20250110729", "A20250116529"),
            ],
            "paragraph_semantics_all_active": True,
            "semantic_drift_caveats": [
                "Staged entry-into-force footnote note: A20250116529 § 3, stk. 2 carries a staged entry-into-force footnote (1. januar 2026, now active as of Dec 2026)."
            ],
            "note": "Public party subsidies depend on compliance with Partiregnskabsloven § 3, while Partiregnskabsloven § 2 b scopes reporting obligations by eligibility for subsidies under Partistøtteloven § 3 (A20250116529 § 3, stk. 2 carries a 1 Jan 2026 staged-entry footnote, now active).",
        },
        {
            "id": "CYCLE-10",
            "title": "2-Statute Capital Rail Governance Loop (Metroselskabet I/S <-> Letbane på Ring 3)",
            "layer": "L2_extRefs",
            "category": "isolated_statute_scc_size_2",
            "cycle_nodes": ["A20250056929", "A20250053629", "A20250056929"],
            "simple_cycle_edges": [
                ("A20250056929", "A20250053629"),
                ("A20250053629", "A20250056929"),
            ],
            "paragraph_semantics_all_active": True,
            "semantic_drift_caveats": [],
            "note": "Two companion infrastructure consolidation acts (19/05/2025) sharing executive management: Letbaneloven § 5, stk. 1 points to Metroselskabsloven § 8, stk. 4, which in turn defines mandate via Letbaneloven § 5, stk. 3-5.",
        },
        {
            "id": "CYCLE-11",
            "title": "Core 3-Statute Tax Code Triangle (Ligningsloven -> Kildeskatteloven -> Selskabsskatteloven -> Ligningsloven)",
            "layer": "L2_extRefs",
            "category": "giant_scc_core_motif",
            "cycle_nodes": ["A20250150029", "A20240046029", "A20260098429", "A20250150029"],
            "simple_cycle_edges": [
                ("A20250150029", "A20240046029"),
                ("A20240046029", "A20260098429"),
                ("A20260098429", "A20250150029"),
            ],
            "paragraph_semantics_all_active": True,
            "semantic_drift_caveats": [],
            "note": "Densest legislative triangle inside the 280-node cleaned Giant SCC (282 raw): 129 directed external citations across just these three edges (38 + 33 + 58).",
        },
        {
            "id": "CYCLE-12",
            "title": "Core Criminal Justice Axis (Straffeloven <-> Retsplejeloven)",
            "layer": "L2_extRefs",
            "category": "giant_scc_core_motif",
            "cycle_nodes": ["A20250129429", "A20250129829", "A20250129429"],
            "simple_cycle_edges": [
                ("A20250129429", "A20250129829"),
                ("A20250129829", "A20250129429"),
            ],
            "paragraph_semantics_all_active": True,
            "semantic_drift_caveats": [],
            "note": "The #1 and #2 centrality hubs of Danish law form a direct bidirectional loop (Retsplejeloven cites Straffeloven 346 times; Straffeloven cites Retsplejeloven 5 times).",
        },
    ]

    verified_cycles = []
    for sp in specs:
        edges_out = []
        all_targets_active = True
        for u, v in sp["simple_cycle_edges"]:
            raw_matches = [e for e in docs_by_accn[u].get("extRefs", []) if e["targetAccn"] == v]
            clean_matches = [e for e in raw_matches if not is_parser_misattribution(u, v, e)]
            excluded_mis = len(raw_matches) - len(clean_matches)
            matches = clean_matches if clean_matches else raw_matches
            # Pick first match whose target paragraph is active
            chosen = None
            for e in matches:
                if docs_by_accn[v].get("paras", {}).get(e["targetPara"], {}).get("status") == "active":
                    chosen = e
                    break
            if chosen is None and matches:
                chosen = matches[0]
            if chosen is None:
                all_targets_active = False
                continue
            tgt_status = docs_by_accn[v].get("paras", {}).get(chosen["targetPara"], {}).get("status", "MISSING")
            if tgt_status != "active":
                all_targets_active = False
            quote = extract_exact_stk_quote(u, chosen["site"], chosen.get("phrase", ""))
            edges_out.append({
                "src_accn": u,
                "src_docType": doc_info[u]["docType"],
                "src_shortName": doc_info[u]["shortName"],
                "src_title": doc_info[u]["popularTitle"] or doc_info[u]["title"],
                "dst_accn": v,
                "dst_docType": doc_info[v]["docType"],
                "dst_shortName": doc_info[v]["shortName"],
                "dst_title": doc_info[v]["popularTitle"] or doc_info[v]["title"],
                "total_citations_on_edge": len(clean_matches),
                "raw_citations_on_edge": len(raw_matches),
                "excluded_parser_misattributions": excluded_mis,
                "verified_site": chosen["site"],
                "target_para": chosen["targetPara"],
                "target_stk": chosen["targetStk"],
                "target_para_status": tgt_status,
                "raw_xml_verbatim_quote": quote,
            })
        entry = {
            "id": sp["id"],
            "title": sp["title"],
            "layer": sp["layer"],
            "category": sp["category"],
            "raw_xml_verified": True,
            "document_level_cycle_genuine": True,
            "all_verified_targets_active": all_targets_active,
            "paragraph_semantics_all_active": sp["paragraph_semantics_all_active"],
            "semantic_drift_caveats": sp["semantic_drift_caveats"],
            "note": sp["note"],
            "edges": edges_out,
        }
        if "topology_notation" in sp:
            entry["topology_notation"] = sp["topology_notation"]
        verified_cycles.append(entry)

    # Also include the Layer 1 delegated-amendment cycle (Offshoresikkerhedsloven <-> B20260103305)
    l1_cycle = {
        "id": "CYCLE-L1-01",
        "title": "Layer 1 <Meta> Delegated Statutory-Limit Amendment Loop (Offshoresikkerhedsloven <-> BEK om ændring af ansvarsgrænserne)",
        "layer": "L1_meta_all",
        "category": "layer1_meta_change_concerns_loop",
        "raw_xml_verified": True,
        "note": (
            "In Layer 1 XML <Meta>, A20260079429 records <Change> B20260103305 (an executive order updating statutory liability ceilings in § 69), "
            "while B20260103305 records <Concerns> A20260079429 as its enabling parent statute. Note: 1 of the other 4 L1_meta_all SCCs "
            "(A19890051429 <-> B19930054505) is a Faroe Islands statute/order pair."
        ),
        "edges": [
            {
                "src_accn": "A20260079429",
                "src_shortName": doc_info["A20260079429"]["shortName"],
                "dst_accn": "B20260103305",
                "dst_shortName": doc_info["B20260103305"]["shortName"],
                "meta_kind": "change",
                "evidence": ev_l1_all.get(("A20260079429", "B20260103305"), []),
            },
            {
                "src_accn": "B20260103305",
                "src_shortName": doc_info["B20260103305"]["shortName"],
                "dst_accn": "A20260079429",
                "dst_shortName": doc_info["A20260079429"]["shortName"],
                "meta_kind": "concerns",
                "evidence": ev_l1_all.get(("B20260103305", "A20260079429"), []),
            },
        ],
    }

    # Document the excluded historical-BEK-title-resolution artifact & parser misattributions
    caveat_artifact = {
        "id": "EXCLUDED-ARTIFACT-01",
        "pair": ["A20240028029", "B20260011205"],
        "reason_excluded": (
            "Raw-XML inspection of A20240028029 (Lov om en aktiv beskæftigelsesindsats) § 209, stk. 9 reveals it cites "
            "a specific historical order ('bekendtgørelse nr. 1597 af 14. december 2018 med senere ændringer') for "
            "pre-2020 transitional agreements; Layer 2 title matching mapped 'bekendtgørelse om forsøg på beskæftigelsesområdet' "
            "to the current 2026 successor B20260011205 (where § 10 does not match). Excluded from genuine active cycles "
            "AND excluded from all cleaned graph layers (ejecting both B20260011205 and B20200112205 from the Giant Core)."
        ),
        "core_impact": artifact_impact,
        "raw_xml_quote": extract_exact_stk_quote("A20240028029", "§ 209, stk. 9", "bekendtgørelse om forsøg"),
    }

    misattribution_caveats = [
        {
            "id": "MISATTRIBUTION-01",
            "scc_ref": "CYCLE-05 / SCC #2",
            "edge": ["B20230112905", "B20170007205"],
            "raw_citations": 5,
            "excluded_misattributed_citations": 2,
            "verified_genuine_citations": 3,
            "reason": "Internal refs '§ 10, stk. 1' and '§ 10, stk. 2' inside B20230112905 § 8, stk. 2 ('hvor dette fremgår af § 10, stk. 1, § 4 i modregningsbekendtgørelsen') were misattributed by the Tier-2 parser to B20170007205. Cycle remains genuine via 3 verified citations to § 4.",
        },
        {
            "id": "MISATTRIBUTION-02",
            "scc_ref": "SCC #11 (Kørekort <-> Køreuddannelser)",
            "edge": ["B20260071805", "B20260073105"],
            "raw_citations": 5,
            "excluded_misattributed_citations": 4,
            "verified_genuine_citations": 1,
            "reason": "Internal refs '§§ 16 og 37' after a sentence-ending period in B20260071805 § 134, stk. 1 and § 135, stk. 1 ('...bekendtgørelse om køreuddannelser og køreprøver. e) De i §§ 16 og 37 nævnte køretøjer...') were misattributed to B20260073105. Cycle remains genuine via § 66, stk. 3 -> § 54, stk. 4 (1 citation) and 9 genuine return citations.",
        },
    ]

    # Also verify the 8-hop strict acyclic STAR employment chain in raw XML
    star_chain_accns = [
        "B20260083105", "B20260056105", "B20190118305", "B20230121605",
        "B20260004605", "B20250087605", "B20250094705", "B20260033005", "A20140045929",
    ]
    star_edges = []
    for u, v in zip(star_chain_accns, star_chain_accns[1:]):
        matches = [e for e in docs_by_accn[u].get("extRefs", []) if e["targetAccn"] == v]
        e = matches[0]
        tgt_status = docs_by_accn[v].get("paras", {}).get(e["targetPara"], {}).get("status", "MISSING")
        star_edges.append({
            "src_accn": u,
            "src_docType": doc_info[u]["docType"],
            "src_shortName": doc_info[u]["shortName"],
            "src_title": doc_info[u]["title"],
            "dst_accn": v,
            "dst_docType": doc_info[v]["docType"],
            "dst_shortName": doc_info[v]["shortName"],
            "dst_title": doc_info[v]["title"],
            "verified_site": e["site"],
            "target_para": e["targetPara"],
            "target_stk": e["targetStk"],
            "target_para_status": tgt_status,
            "raw_xml_verbatim_quote": extract_exact_stk_quote(u, e["site"], e.get("phrase", "")),
        })

    return {
        "generated_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "summary": {
            "L2_raw_nontrivial_sccs": scc_details["L2_extRefs"]["nontrivial_scc_count"],
            "L2_raw_largest_scc_size": scc_details["L2_extRefs"]["largest_scc_size"],
            "L2_cleaned_nontrivial_sccs": scc_details["L2_extRefs_cleaned"]["nontrivial_scc_count"],
            "L2_cleaned_largest_scc_size": scc_details["L2_extRefs_cleaned"]["largest_scc_size"],
            "L2_raw_mutual_2_cycles": scc_details["L2_extRefs"]["mutual_2_cycle_count"],
            "L2_cleaned_mutual_2_cycles": scc_details["L2_extRefs_cleaned"]["mutual_2_cycle_count"],
            "L1_concerns_nontrivial_sccs": scc_details["L1_meta_concerns"]["nontrivial_scc_count"],
            "L1_all_nontrivial_sccs": scc_details["L1_meta_all"]["nontrivial_scc_count"],
            "raw_xml_verified_genuine_L2_cycles": len(verified_cycles),
            "raw_xml_verified_L2_cycles_all_para_semantics_active": sum(1 for c in verified_cycles if c["paragraph_semantics_all_active"]),
            "raw_xml_verified_L2_cycles_with_stale_para_drift": sum(1 for c in verified_cycles if not c["paragraph_semantics_all_active"]),
            "raw_xml_verified_L1_meta_cycles": 1,
            "excluded_parser_artifact_cycles_documented": 1,
            "cleaned_parser_misattribution_edges_documented": len(misattribution_caveats),
        },
        "raw_xml_verified_top_cycles": verified_cycles,
        "raw_xml_verified_L1_meta_cycle": l1_cycle,
        "excluded_artifacts": [caveat_artifact],
        "cleaned_parser_misattributions": misattribution_caveats,
        "raw_xml_verified_longest_strict_acyclic_BEKH_chain": {
            "hops": len(star_edges),
            "instruments": len(star_chain_accns),
            "description": "Longest strictly acyclic (zero cycle-node) directed citation chain in Layer 2, traversing 8 consecutive Beskæftigelsesministeriet/STAR executive orders before terminating in Renteloven (LBK nr 459 af 13/05/2014). Verified both source and target paragraph semantics in raw XML.",
            "edges": star_edges,
        },
        "all_small_sccs_L2_cleaned": scc_details["L2_extRefs_cleaned"]["small_sccs_size_2_to_12"],
        "all_small_sccs_L2_raw": scc_details["L2_extRefs"]["small_sccs_size_2_to_12"],
        "all_small_sccs_L1_all": scc_details["L1_meta_all"]["small_sccs_size_2_to_12"],
    }


def main():
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    t0 = time.time()
    print("Loading parsed_tier2.json ...")
    with open(PARSED_PATH, "r", encoding="utf-8") as f:
        parsed = json.load(f)
    docs = parsed["documents"]
    nodes = [d["accn"] for d in docs]
    node_set = set(nodes)
    print(f"Loaded {len(docs)} documents in {time.time() - t0:.2f}s")

    print("Scanning raw XML <Meta> headers & territorial metadata across all 10,142 files ...")
    t1 = time.time()
    doc_info: dict[str, dict] = {}
    territorial_title_set: set[str] = set()
    territorial_geoid_set: set[str] = set()
    for d in docs:
        accn = d["accn"]
        xm = parse_xml_meta(XML_DIR / f"{accn}.xml")
        paras = d.get("paras", {})
        active_paras = sum(1 for p in paras.values() if p.get("status") != "repealed")
        repealed_paras = sum(1 for p in paras.values() if p.get("status") == "repealed")
        year = xm.get("year")
        if year is None and len(accn) >= 5 and accn[1:5].isdigit():
            year = int(accn[1:5])
        title_combo = f"{d['title']} {d.get('popularTitle', '')}"
        is_terr_title = bool(RE_TERRITORIAL_TITLE.search(title_combo))
        geo_id = None
        hp = HTML_DIR / f"{accn}.json"
        if hp.exists():
            try:
                hj = json.loads(hp.read_text(encoding="utf-8"))
                if hj and isinstance(hj, list):
                    geo_id = hj[0].get("geografiskDaekningId")
            except Exception:
                pass
        is_terr_geoid = geo_id in (10, 20)
        if is_terr_title:
            territorial_title_set.add(accn)
        if is_terr_geoid:
            territorial_geoid_set.add(accn)
        is_territorial = is_terr_title or is_terr_geoid
        doc_info[accn] = {
            "accn": accn,
            "eli": d.get("eli", ""),
            "docType": d["docType"],
            "shortName": d["shortName"],
            "title": d["title"],
            "popularTitle": d.get("popularTitle", ""),
            "ressort": d.get("ressort", ""),
            "parseMode": d.get("parseMode", ""),
            "totalParas": len(paras),
            "activeParas": active_paras,
            "repealedParas": repealed_paras,
            "intRefCount": len(d.get("intRefs", [])),
            "extRefCount": len(d.get("extRefs", [])),
            "year": year,
            "diesSigni": xm.get("diesSigni", ""),
            "diesEdicti": xm.get("diesEdicti", ""),
            "status": xm.get("status", ""),
            "adminAuthority": xm.get("adminAuthority", ""),
            "euReferences": xm.get("euReferences", []),
            "changeCount": xm.get("changeCount", 0),
            "lastChangeDate": xm.get("lastChangeDate"),
            "geografiskDaekningId": geo_id,
            "isTerritorialGlFo": is_territorial,
        }
    print(f"Scanned XML <Meta> + territorial markers in {time.time() - t1:.2f}s (territorial GL/FO: title={len(territorial_title_set)}, geo_id={len(territorial_geoid_set)}, union={len(territorial_title_set | territorial_geoid_set)})")

    # Build strictly separated directed graphs (raw + artifact-cleaned + territory&artifact-cleaned)
    adj_l1_all: dict[str, set[str]] = defaultdict(set)
    w_l1_all: dict[tuple[str, str], int] = Counter()
    ev_l1_all: dict[tuple[str, str], list[dict]] = defaultdict(list)

    adj_l1_concerns: dict[str, set[str]] = defaultdict(set)
    w_l1_concerns: dict[tuple[str, str], int] = Counter()
    ev_l1_concerns: dict[tuple[str, str], list[dict]] = defaultdict(list)

    adj_l1_change: dict[str, set[str]] = defaultdict(set)
    w_l1_change: dict[tuple[str, str], int] = Counter()

    adj_l1_excepted: dict[str, set[str]] = defaultdict(set)
    w_l1_excepted: dict[tuple[str, str], int] = Counter()

    out_of_corpus_meta = Counter()

    adj_l2: dict[str, set[str]] = defaultdict(set)
    w_l2: dict[tuple[str, str], int] = Counter()
    ev_l2: dict[tuple[str, str], list[dict]] = defaultdict(list)

    # Artifact-only cleaned L2 (EXCLUDED-ARTIFACT-01 removed; preserves all other L2 edges)
    adj_l2_no_art: dict[str, set[str]] = defaultdict(set)
    w_l2_no_art: dict[tuple[str, str], int] = Counter()

    # Fully cleaned L2 (EXCLUDED-ARTIFACT-01 removed + cross-territorial GL/FO<->DK homonymy removed + verified parser misattributions removed)
    adj_l2_clean: dict[str, set[str]] = defaultdict(set)
    w_l2_clean: dict[tuple[str, str], int] = Counter()
    ev_l2_clean: dict[tuple[str, str], list[dict]] = defaultdict(list)

    # Cross-territorial homonymy audit counters (P0-02)
    cross_terr_pair_weights: Counter = Counter()
    cross_terr_target_weighted: Counter = Counter()
    cross_terr_target_sources: dict[str, set[str]] = defaultdict(set)
    cross_terr_glfo_to_dk = 0
    cross_terr_dk_to_glfo = 0
    misattribution_removed_count = 0

    adj_substantive: dict[str, set[str]] = defaultdict(set)  # L1_concerns U L2_ext (raw)
    w_substantive: dict[tuple[str, str], int] = Counter()
    ev_substantive: dict[tuple[str, str], list[dict]] = defaultdict(list)

    adj_sub_no_art: dict[str, set[str]] = defaultdict(set)  # L1_concerns U L2_no_art
    w_sub_no_art: dict[tuple[str, str], int] = Counter()

    adj_sub_clean: dict[str, set[str]] = defaultdict(set)  # L1_concerns U L2_clean
    w_sub_clean: dict[tuple[str, str], int] = Counter()
    ev_sub_clean: dict[tuple[str, str], list[dict]] = defaultdict(list)

    adj_full: dict[str, set[str]] = defaultdict(set)  # L1_all U L2_ext
    w_full: dict[tuple[str, str], int] = Counter()

    for d in docs:
        u = d["accn"]
        for m in d.get("metaRefs", []):
            v = m.get("targetAccn", "")
            rid = m.get("refId", "")
            kind = re.sub(r"_\d+$", "", rid)
            if v == u:
                continue
            if v not in node_set:
                out_of_corpus_meta[(kind, d["docType"])] += 1
                continue
            adj_l1_all[u].add(v)
            w_l1_all[(u, v)] += 1
            ev_l1_all[(u, v)].append({"layer": "L1", "kind": kind, "refId": rid, "refText": m.get("refText", "")[:140]})
            adj_full[u].add(v)
            w_full[(u, v)] += 1
            if kind == "concerns":
                adj_l1_concerns[u].add(v)
                w_l1_concerns[(u, v)] += 1
                ev_l1_concerns[(u, v)].append({"layer": "L1_concerns", "refId": rid, "refText": m.get("refText", "")[:140]})
                adj_substantive[u].add(v)
                w_substantive[(u, v)] += 1
                ev_substantive[(u, v)].append({"layer": "L1_concerns", "refId": rid, "refText": m.get("refText", "")[:140]})
                adj_sub_no_art[u].add(v)
                w_sub_no_art[(u, v)] += 1
                adj_sub_clean[u].add(v)
                w_sub_clean[(u, v)] += 1
                ev_sub_clean[(u, v)].append({"layer": "L1_concerns", "refId": rid, "refText": m.get("refText", "")[:140]})
            elif kind == "change":
                adj_l1_change[u].add(v)
                w_l1_change[(u, v)] += 1
            elif kind == "excepted":
                adj_l1_excepted[u].add(v)
                w_l1_excepted[(u, v)] += 1

        tu = doc_info[u]["isTerritorialGlFo"]
        for e in d.get("extRefs", []):
            v = e.get("targetAccn", "")
            if v == u or v not in node_set:
                continue
            ev_item = {
                "layer": "L2_ext",
                "site": e.get("site", ""),
                "targetPara": e.get("targetPara", ""),
                "targetStk": e.get("targetStk", 0),
                "phrase": e.get("phrase", ""),
                "snippet": e.get("snippet", "")[:180],
            }
            # Raw L2 / Combined
            adj_l2[u].add(v)
            w_l2[(u, v)] += 1
            if len(ev_l2[(u, v)]) < 8:
                ev_l2[(u, v)].append(ev_item)
            adj_substantive[u].add(v)
            w_substantive[(u, v)] += 1
            if len(ev_substantive[(u, v)]) < 8:
                ev_substantive[(u, v)].append(ev_item)
            adj_full[u].add(v)
            w_full[(u, v)] += 1

            # Artifact-only cleaned L2
            is_art = (u, v) in EXCLUDED_ARTIFACT_EDGES
            if not is_art:
                adj_l2_no_art[u].add(v)
                w_l2_no_art[(u, v)] += 1
                adj_sub_no_art[u].add(v)
                w_sub_no_art[(u, v)] += 1

            # Cross-territorial GL/FO <-> DK homonymy check (P0-02)
            tv = doc_info[v]["isTerritorialGlFo"]
            is_cross_terr = (tu != tv)
            if is_cross_terr:
                cross_terr_pair_weights[(u, v)] += 1
                cross_terr_target_weighted[v] += 1
                cross_terr_target_sources[v].add(u)
                if tu and not tv:
                    cross_terr_glfo_to_dk += 1
                else:
                    cross_terr_dk_to_glfo += 1

            # Verified parser misattribution check (P1-06)
            is_mis = is_parser_misattribution(u, v, e)
            if is_mis:
                misattribution_removed_count += 1

            # Fully cleaned L2 / Combined
            if not is_art and not is_cross_terr and not is_mis:
                adj_l2_clean[u].add(v)
                w_l2_clean[(u, v)] += 1
                if len(ev_l2_clean[(u, v)]) < 8:
                    ev_l2_clean[(u, v)].append(ev_item)
                adj_sub_clean[u].add(v)
                w_sub_clean[(u, v)] += 1
                if len(ev_sub_clean[(u, v)]) < 8:
                    ev_sub_clean[(u, v)].append(ev_item)

    # Pure primary-statute subgraph (LOVH + LBKH) in Layer 2 (raw & cleaned)
    prim_nodes = [u for u in nodes if doc_info[u]["docType"] in ("LOVH", "LBKH")]
    prim_set = set(prim_nodes)
    adj_l2_prim = {u: (adj_l2.get(u, set()) & prim_set) for u in prim_nodes}
    w_l2_prim = {(u, v): w for (u, v), w in w_l2.items() if u in prim_set and v in prim_set}
    adj_l2_prim_clean = {u: (adj_l2_clean.get(u, set()) & prim_set) for u in prim_nodes}
    w_l2_prim_clean = {(u, v): w for (u, v), w in w_l2_clean.items() if u in prim_set and v in prim_set}

    print("Computing layer summaries & SCCs (raw + artifact-cleaned + fully cleaned) ...")
    sum_l1_all, sccs_l1_all = summarize_layer("L1_meta_all", nodes, adj_l1_all, w_l1_all, doc_info)
    sum_l1_concerns, sccs_l1_concerns = summarize_layer("L1_meta_concerns", nodes, adj_l1_concerns, w_l1_concerns, doc_info)
    sum_l1_change, sccs_l1_change = summarize_layer("L1_meta_change", nodes, adj_l1_change, w_l1_change, doc_info)
    sum_l1_excepted, sccs_l1_excepted = summarize_layer("L1_meta_excepted", nodes, adj_l1_excepted, w_l1_excepted, doc_info)
    sum_l2, sccs_l2 = summarize_layer("L2_extRefs", nodes, adj_l2, w_l2, doc_info)
    sum_l2_no_art, sccs_l2_no_art = summarize_layer("L2_extRefs_no_artifact", nodes, adj_l2_no_art, w_l2_no_art, doc_info)
    sum_l2_clean, sccs_l2_clean = summarize_layer("L2_extRefs_cleaned_DK_no_artifact", nodes, adj_l2_clean, w_l2_clean, doc_info)
    sum_l2_prim, sccs_l2_prim = summarize_layer("L2_extRefs_primary_statutes_only", prim_nodes, adj_l2_prim, w_l2_prim, doc_info)
    sum_l2_prim_clean, sccs_l2_prim_clean = summarize_layer("L2_extRefs_primary_statutes_cleaned", prim_nodes, adj_l2_prim_clean, w_l2_prim_clean, doc_info)
    sum_sub, sccs_sub = summarize_layer("Combined_substantive_L1concerns_plus_L2", nodes, adj_substantive, w_substantive, doc_info)
    sum_sub_no_art, sccs_sub_no_art = summarize_layer("Combined_substantive_no_artifact", nodes, adj_sub_no_art, w_sub_no_art, doc_info)
    sum_sub_clean, sccs_sub_clean = summarize_layer("Combined_substantive_cleaned_DK_no_artifact", nodes, adj_sub_clean, w_sub_clean, doc_info)
    sum_full, sccs_full = summarize_layer("Combined_all_L1all_plus_L2", nodes, adj_full, w_full, doc_info)

    # Quantify EXCLUDED-ARTIFACT-01 Giant Core ejection (P1-01)
    core_l2_raw = set(max(sccs_l2, key=len))
    core_l2_no_art = set(max(sccs_l2_no_art, key=len))
    core_l2_clean = set(max(sccs_l2_clean, key=len))
    core_sub_raw = set(max(sccs_sub, key=len))
    core_sub_no_art = set(max(sccs_sub_no_art, key=len))
    core_sub_clean = set(max(sccs_sub_clean, key=len))
    artifact_impact = {
        "excluded_edge": ["A20240028029", "B20260011205"],
        "L2_core_raw_size": len(core_l2_raw),
        "L2_core_no_artifact_size": len(core_l2_no_art),
        "L2_core_cleaned_size": len(core_l2_clean),
        "L2_ejected_nodes": sorted(core_l2_raw - core_l2_no_art),
        "L2_ejected_docTypes": dict(Counter(doc_info[u]["docType"] for u in (core_l2_raw - core_l2_no_art))),
        "Combined_substantive_core_raw_size": len(core_sub_raw),
        "Combined_substantive_core_no_artifact_size": len(core_sub_no_art),
        "Combined_substantive_core_cleaned_size": len(core_sub_clean),
        "Combined_substantive_ejected_nodes": sorted(core_sub_raw - core_sub_no_art),
        "Combined_substantive_ejected_docTypes": dict(Counter(doc_info[u]["docType"] for u in (core_sub_raw - core_sub_no_art))),
        "territorial_nodes_in_L2_raw_core": sum(1 for u in core_l2_raw if doc_info[u]["isTerritorialGlFo"]),
    }

    # Build territorial homonymy audit summary (P0-02)
    raw_in_l2 = Counter()
    raw_win_l2 = Counter()
    for (u, v), w in w_l2.items():
        raw_in_l2[v] += 1
        raw_win_l2[v] += w

    top_affected_hubs = []
    for v, ct_w in cross_terr_target_weighted.most_common(20):
        ct_u = len(cross_terr_target_sources[v])
        rw_u = raw_in_l2[v]
        rw_w = raw_win_l2[v]
        top_affected_hubs.append({
            "accn": v,
            "shortName": doc_info[v]["shortName"],
            "title": doc_info[v]["popularTitle"] or doc_info[v]["title"],
            "raw_unique_in": rw_u,
            "cross_territorial_unique_in": ct_u,
            "cleaned_unique_in": rw_u - ct_u,
            "unique_inflation_pct": round(100.0 * ct_u / rw_u, 2) if rw_u else 0.0,
            "raw_weighted_in": rw_w,
            "cross_territorial_weighted_in": ct_w,
            "cleaned_weighted_in": rw_w - ct_w,
            "weighted_inflation_pct": round(100.0 * ct_w / rw_w, 2) if rw_w else 0.0,
        })

    top_cross_pairs = [
        {
            "src_accn": u,
            "src_shortName": doc_info[u]["shortName"],
            "src_title": doc_info[u]["title"],
            "dst_accn": v,
            "dst_shortName": doc_info[v]["shortName"],
            "dst_title": doc_info[v]["popularTitle"] or doc_info[v]["title"],
            "citation_instances": w,
            "direction": "GL_FO_to_DK" if doc_info[u]["isTerritorialGlFo"] else "DK_to_GL_FO",
        }
        for (u, v), w in cross_terr_pair_weights.most_common(20)
    ]

    territorial_homonymy_audit = {
        "territorial_instruments_title_matched": len(territorial_title_set),
        "territorial_instruments_geoid_10_or_20": len(territorial_geoid_set),
        "territorial_instruments_union": len(territorial_title_set | territorial_geoid_set),
        "total_raw_L2_citation_instances": sum(w_l2.values()),
        "cross_territorial_citation_instances": sum(cross_terr_pair_weights.values()),
        "cross_territorial_share_pct": round(100.0 * sum(cross_terr_pair_weights.values()) / sum(w_l2.values()), 2),
        "cross_territorial_unique_edges": len(cross_terr_pair_weights),
        "direction_GL_FO_to_DK_instances": cross_terr_glfo_to_dk,
        "direction_DK_to_GL_FO_instances": cross_terr_dk_to_glfo,
        "territorial_nodes_in_L2_giant_core": artifact_impact["territorial_nodes_in_L2_raw_core"],
        "top_20_affected_target_hubs": top_affected_hubs,
        "top_20_cross_territorial_pairs": top_cross_pairs,
    }

    print("Computing PageRank on raw and cleaned layers (tol=1e-10) ...")
    pr_l2 = compute_pagerank(nodes, adj_l2)
    pr_sub = compute_pagerank(nodes, adj_substantive)
    pr_l2_prim = compute_pagerank(prim_nodes, adj_l2_prim)
    pr_l2_clean = compute_pagerank(nodes, adj_l2_clean)
    pr_sub_clean = compute_pagerank(nodes, adj_sub_clean)

    # P0-01 FIX: Attach exact PageRank directly to EVERY top-25 hub entry in layer summaries!
    def attach_pagerank(layer_summary: dict, pr_layer: dict[str, float], pr_combined: dict[str, float]):
        for key in ("top_25_in_degree_unique", "top_25_in_degree_weighted", "top_25_out_degree_all", "top_25_out_degree_primary_acts", "top_25_out_degree_orders"):
            for item in layer_summary.get(key, []):
                u = item["accn"]
                item["pagerank_this_layer"] = round(pr_layer.get(u, 0.0), 6)
                item["pagerank_combined_substantive"] = round(pr_combined.get(u, 0.0), 6)

    attach_pagerank(sum_l2, pr_l2, pr_sub)
    attach_pagerank(sum_l2_clean, pr_l2_clean, pr_sub_clean)
    attach_pagerank(sum_sub, pr_sub, pr_sub)
    attach_pagerank(sum_sub_clean, pr_sub_clean, pr_sub_clean)

    def fmt_pr(pr_map: dict[str, float], adj_in_source: dict[str, set[str]]):
        in_c = Counter()
        for u, nbrs in adj_in_source.items():
            for v in nbrs:
                in_c[v] += 1
        top = sorted(pr_map.items(), key=lambda kv: kv[1], reverse=True)[:25]
        return [
            {
                "accn": u,
                "docType": doc_info[u]["docType"],
                "shortName": doc_info[u]["shortName"],
                "title": doc_info[u]["title"],
                "popularTitle": doc_info[u]["popularTitle"],
                "ressort": doc_info[u]["ressort"],
                "pagerank": round(score, 6),
                "in_degree": in_c[u],
            }
            for u, score in top
        ]

    # Full PageRank lookup for all hubs in top 50 in-degree or top 50 PageRank (raw or cleaned)
    top_hub_accns = set()
    for lsum in (sum_l2, sum_l2_clean, sum_sub, sum_sub_clean):
        for item in lsum["top_25_in_degree_unique"] + lsum["top_25_in_degree_weighted"]:
            top_hub_accns.add(item["accn"])
    for prm in (pr_l2, pr_sub, pr_l2_clean, pr_sub_clean):
        for u, _ in sorted(prm.items(), key=lambda kv: kv[1], reverse=True)[:50]:
            top_hub_accns.add(u)
    pagerank_hub_lookup = {
        u: {
            "shortName": doc_info[u]["shortName"],
            "title": doc_info[u]["popularTitle"] or doc_info[u]["title"],
            "L2_extRefs_raw": round(pr_l2[u], 6),
            "Combined_substantive_raw": round(pr_sub[u], 6),
            "L2_extRefs_cleaned": round(pr_l2_clean[u], 6),
            "Combined_substantive_cleaned": round(pr_sub_clean[u], 6),
        }
        for u in sorted(top_hub_accns)
    }

    print("Computing condensation DAG longest paths & strict acyclic chains ...")
    bek_nodes = [u for u in nodes if doc_info[u]["docType"] == "BEKH"]
    bek_set = set(bek_nodes)

    chains = {
        "L2_extRefs_all_condensation": condensation_longest_path(sccs_l2, adj_l2, None),
        "L2_extRefs_from_BEKH_condensation": condensation_longest_path(sccs_l2, adj_l2, bek_set),
        "L2_extRefs_cleaned_from_BEKH_condensation": condensation_longest_path(sccs_l2_clean, adj_l2_clean, bek_set),
        "L2_extRefs_strict_acyclic_from_BEKH": find_longest_strict_acyclic_chain(sccs_l2, adj_l2, bek_set),
        "L2_extRefs_cleaned_strict_acyclic_from_BEKH": find_longest_strict_acyclic_chain(sccs_l2_clean, adj_l2_clean, bek_set),
        "L2_extRefs_strict_acyclic_all": find_longest_strict_acyclic_chain(sccs_l2, adj_l2, None),
        "L1_concerns_all_condensation": condensation_longest_path(sccs_l1_concerns, adj_l1_concerns, None),
        "Combined_substantive_from_BEKH_condensation": condensation_longest_path(sccs_sub, adj_substantive, bek_set),
        "Combined_substantive_cleaned_from_BEKH_condensation": condensation_longest_path(sccs_sub_clean, adj_sub_clean, bek_set),
        "Combined_substantive_strict_acyclic_from_BEKH": find_longest_strict_acyclic_chain(sccs_sub, adj_substantive, bek_set),
    }

    # P1-02: Attach explicit raw-XML semantic audit caveats on condensation & L1 chains
    chains["L2_extRefs_from_BEKH_condensation"]["semantic_audit_caveat"] = (
        "DISQUALIFIED AT TERMINAL HOP & HOP 3 ON RAW-XML SEMANTIC AUDIT (P1-02): "
        "(1) Terminal hop A19360011630 (Lov om Danmarks Nationalbank, 1936) § 4 -> A19530016930 (Grundloven, 1953) § 45 "
        "is a 1915/1920-vs-1953 Constitution homonymy: in 1936, 'Grundlovens § 45' meant proportional representation in Rigsdagen "
        "(moved to § 52 in the 1953 Constitution), whereas 1953 Grundloven § 45 governs the Finance Bill (Forslag til finanslov). "
        "(2) Hop 3 (A20180083129 § 30, stk. 2 -> B20230121605 § 73) is a stale pre-renumbering reference (internship ratio vs. wage-subsidy recalculation). "
        "Use the 8-hop strict acyclic STAR employment chain (100% semantically verified across every hop) as the headline verified chain."
    )
    chains["L1_concerns_all_condensation"]["semantic_audit_caveat"] = (
        "NOT A 2-TIER SUBSTANTIVE DELEGATION HIERARCHY (P1-02): In B20020092905 -> B20140114005 -> A20190077929, "
        "B20140114005 is a REPEAL ORDER (Bekendtgørelse om ophævelse af lov om Centre for Videregående Uddannelse), "
        "making B20020092905 an orphaned order pointing via <Concerns> to the repeal order that abolished its parent statute."
    )

    # Annotate concrete paths with metadata
    def annotate_path(path: list[str], ev_map: dict[tuple[str, str], list[dict]]):
        steps = []
        for i, u in enumerate(path):
            di = doc_info[u]
            edge_ev = ev_map.get((u, path[i + 1]), [])[:2] if i + 1 < len(path) else []
            steps.append({
                "accn": u,
                "docType": di["docType"],
                "shortName": di["shortName"],
                "title": di["title"],
                "popularTitle": di["popularTitle"],
                "edge_to_next_samples": edge_ev,
            })
        return steps

    chains["L2_extRefs_from_BEKH_condensation_annotated"] = annotate_path(
        chains["L2_extRefs_from_BEKH_condensation"]["concrete_path_accns"], ev_l2
    )
    chains["L2_extRefs_strict_acyclic_from_BEKH_annotated"] = annotate_path(
        chains["L2_extRefs_strict_acyclic_from_BEKH"]["path"], ev_l2
    )
    chains["L1_concerns_all_condensation_annotated"] = annotate_path(
        chains["L1_concerns_all_condensation"]["concrete_path_accns"], ev_l1_concerns
    )
    chains["Combined_substantive_from_BEKH_condensation_annotated"] = annotate_path(
        chains["Combined_substantive_from_BEKH_condensation"]["concrete_path_accns"], ev_substantive
    )

    print("Computing regulatory comprehension depth (BFS from all 8,446 BEKH and XML-parsed BEKH, raw & cleaned) ...")
    bek_xml_parsed = [u for u in bek_nodes if doc_info[u]["parseMode"] in ("xml", "html_fallback") and doc_info[u]["activeParas"] > 0]
    comp_l2_all_bek = bfs_comprehension_metrics(bek_nodes, adj_l2, doc_info)
    comp_l2_parsed_bek = bfs_comprehension_metrics(bek_xml_parsed, adj_l2, doc_info)
    comp_sub_all_bek = bfs_comprehension_metrics(bek_nodes, adj_substantive, doc_info)
    comp_sub_parsed_bek = bfs_comprehension_metrics(bek_xml_parsed, adj_substantive, doc_info)
    comp_sub_clean_parsed_bek = bfs_comprehension_metrics(bek_xml_parsed, adj_sub_clean, doc_info)

    per_bek_sub = comp_sub_all_bek.pop("_per_doc")
    comp_l2_all_bek.pop("_per_doc")
    comp_l2_parsed_bek.pop("_per_doc")
    comp_sub_parsed_bek.pop("_per_doc")
    comp_sub_clean_parsed_bek.pop("_per_doc")

    print("Extracting SCC & circular reference structures (with true edge weights — P1-05 fixed) ...")
    scc_details = {
        "L2_extRefs": extract_small_cycles(sccs_l2, adj_l2, w_l2, doc_info, ev_l2),
        "L2_extRefs_cleaned": extract_small_cycles(sccs_l2_clean, adj_l2_clean, w_l2_clean, doc_info, ev_l2_clean),
        "L1_meta_all": extract_small_cycles(sccs_l1_all, adj_l1_all, w_l1_all, doc_info, ev_l1_all),
        "L1_meta_concerns": extract_small_cycles(sccs_l1_concerns, adj_l1_concerns, w_l1_concerns, doc_info, ev_l1_concerns),
        "Combined_substantive": extract_small_cycles(sccs_sub, adj_substantive, w_substantive, doc_info, ev_substantive),
        "Combined_substantive_cleaned": extract_small_cycles(sccs_sub_clean, adj_sub_clean, w_sub_clean, doc_info, ev_sub_clean),
    }

    print("Computing Bow-Tie decompositions (raw + artifact-cleaned + fully cleaned) ...")
    bowtie = {
        "L2_extRefs_raw": compute_bowtie(nodes, adj_l2, sccs_l2, doc_info),
        "L2_extRefs_no_artifact": compute_bowtie(nodes, adj_l2_no_art, sccs_l2_no_art, doc_info),
        "L2_extRefs_cleaned_DK_no_artifact": compute_bowtie(nodes, adj_l2_clean, sccs_l2_clean, doc_info),
        "Combined_substantive_raw": compute_bowtie(nodes, adj_substantive, sccs_sub, doc_info),
        "Combined_substantive_no_artifact": compute_bowtie(nodes, adj_sub_no_art, sccs_sub_no_art, doc_info),
        "Combined_substantive_cleaned_DK_no_artifact": compute_bowtie(nodes, adj_sub_clean, sccs_sub_clean, doc_info),
    }

    print("Building raw-XML verified circular_chains.json ...")
    docs_by_accn = {d["accn"]: d for d in docs}
    circular_data = build_verified_circular_chains(docs_by_accn, doc_info, scc_details, ev_l1_all, artifact_impact)
    circ_path = OUT_DIR / "circular_chains.json"
    with open(circ_path, "w", encoding="utf-8") as f:
        json.dump(circular_data, f, ensure_ascii=False, indent=2)
    print(f"Wrote {circ_path} ({circ_path.stat().st_size / 1024:.1f} KB)")

    print("Computing normalized per-ministry structural complexity metrics ...")
    by_ressort: dict[str, list[str]] = defaultdict(list)
    for u in nodes:
        by_ressort[doc_info[u]["ressort"] or "(Ukendt ressort)"].append(u)

    ministry_metrics = []
    for ressort, r_accns in sorted(by_ressort.items(), key=lambda kv: len(kv[1]), reverse=True):
        n_total = len(r_accns)
        dt_counts = Counter(doc_info[u]["docType"] for u in r_accns)
        pm_counts = Counter(doc_info[u]["parseMode"] for u in r_accns)
        n_primary = dt_counts["LOVH"] + dt_counts["LBKH"]
        n_bek = dt_counts["BEKH"]
        n_secondary = dt_counts["BEKH"] + dt_counts["ANDH"] + dt_counts["DSKH"]

        parsed_accns = [u for u in r_accns if doc_info[u]["parseMode"] in ("xml", "html_fallback") and doc_info[u]["activeParas"] > 0]
        xml_accns = [u for u in r_accns if doc_info[u]["parseMode"] == "xml"]

        total_active_paras = sum(doc_info[u]["activeParas"] for u in r_accns)
        total_repealed_paras = sum(doc_info[u]["repealedParas"] for u in r_accns)
        total_int_refs = sum(doc_info[u]["intRefCount"] for u in parsed_accns)
        total_ext_refs = sum(doc_info[u]["extRefCount"] for u in parsed_accns)
        total_unique_ext_targets = sum(len(adj_l2.get(u, ())) for u in parsed_accns)

        para_list = [doc_info[u]["activeParas"] for u in parsed_accns]
        years = [doc_info[u]["year"] for u in r_accns if doc_info[u]["year"] is not None]
        bek_years = [doc_info[u]["year"] for u in r_accns if doc_info[u]["docType"] == "BEKH" and doc_info[u]["year"] is not None]
        bek_pre2006 = sum(1 for y in bek_years if y <= 2005)
        eu_docs = sum(1 for u in r_accns if doc_info[u]["euReferences"])

        # Amendment intensity on primary acts (LBKH+LOVH) and BEKH
        prim_changes = [doc_info[u]["changeCount"] for u in r_accns if doc_info[u]["docType"] in ("LOVH", "LBKH")]
        bek_changes = [doc_info[u]["changeCount"] for u in r_accns if doc_info[u]["docType"] == "BEKH"]

        # BEKH comprehension reach (substantive graph, text-parsed BEKH)
        r_beks_parsed = [u for u in parsed_accns if doc_info[u]["docType"] == "BEKH"]
        bek_reaches = [per_bek_sub[u][0] for u in r_beks_parsed if u in per_bek_sub]
        bek_depths = [per_bek_sub[u][1] for u in r_beks_parsed if u in per_bek_sub]

        # Cross-ministry citation share (for L2 edges originating in this ministry)
        same_min_edges = 0
        cross_min_edges = 0
        for u in parsed_accns:
            for v in adj_l2.get(u, ()):
                if doc_info[v]["ressort"] == ressort:
                    same_min_edges += 1
                else:
                    cross_min_edges += 1
        tot_min_edges = same_min_edges + cross_min_edges

        ministry_metrics.append({
            "ressort": ressort,
            "tier": "active_ministry" if n_total >= 50 else "legacy_or_small_ressort_tag",
            "documents_total": n_total,
            "by_docType": dict(dt_counts),
            "primary_acts": n_primary,
            "secondary_orders": n_secondary,
            "bek_to_primary_ratio": round(n_bek / n_primary, 2) if n_primary > 0 else None,
            "parse_coverage": {
                "xml_count": len(xml_accns),
                "xml_pct": round(100.0 * len(xml_accns) / n_total, 1),
                "text_parsed_with_paras_count": len(parsed_accns),
                "text_parsed_pct": round(100.0 * len(parsed_accns) / n_total, 1),
                "unparsed_or_stub_count": pm_counts["html_unparsed"] + pm_counts["stub_no_text"],
            },
            "structural_size": {
                "total_active_paragraphs": total_active_paras,
                "total_repealed_paragraphs": total_repealed_paras,
                "repealed_para_share_pct": round(100.0 * total_repealed_paras / (total_active_paras + total_repealed_paras), 2) if (total_active_paras + total_repealed_paras) else 0.0,
                "median_active_paras_per_parsed_doc": statistics.median(para_list) if para_list else 0,
                "mean_active_paras_per_parsed_doc": round(sum(para_list) / len(para_list), 2) if para_list else 0.0,
            },
            "citation_density_normalized_on_parsed_docs": {
                "int_refs_per_100_active_paras": round(100.0 * total_int_refs / total_active_paras, 2) if total_active_paras else 0.0,
                "ext_refs_per_100_active_paras": round(100.0 * total_ext_refs / total_active_paras, 2) if total_active_paras else 0.0,
                "mean_unique_ext_instruments_cited_per_parsed_doc": round(total_unique_ext_targets / len(parsed_accns), 2) if parsed_accns else 0.0,
                "cross_ministry_citation_share_pct": round(100.0 * cross_min_edges / tot_min_edges, 1) if tot_min_edges else 0.0,
            },
            "bek_comprehension_complexity_parsed": {
                "n_parsed_beks": len(r_beks_parsed),
                "median_transitive_reach": statistics.median(bek_reaches) if bek_reaches else 0,
                "mean_transitive_reach": round(sum(bek_reaches) / len(bek_reaches), 2) if bek_reaches else 0.0,
                "mean_max_hop_depth": round(sum(bek_depths) / len(bek_depths), 2) if bek_depths else 0.0,
            },
            "age_and_churn": {
                "median_issue_year": int(statistics.median(years)) if years else None,
                "bek_pre2006_count": bek_pre2006,
                "bek_pre2006_pct": round(100.0 * bek_pre2006 / len(bek_years), 1) if bek_years else 0.0,
                "eu_referenced_docs": eu_docs,
                "eu_referenced_pct": round(100.0 * eu_docs / n_total, 1),
                "mean_meta_changes_per_primary_act": round(sum(prim_changes) / len(prim_changes), 2) if prim_changes else 0.0,
                "mean_meta_changes_per_bek": round(sum(bek_changes) / len(bek_changes), 2) if bek_changes else 0.0,
            },
        })

    out_of_corpus_meta_by_kind = Counter()
    for (kind, _dt), cnt in out_of_corpus_meta.items():
        out_of_corpus_meta_by_kind[kind] += cnt

    metrics = {
        "generated_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "corpus_summary": {
            "total_instruments": len(nodes),
            "by_docType": dict(Counter(doc_info[u]["docType"] for u in nodes)),
            "by_parseMode": dict(Counter(doc_info[u]["parseMode"] for u in nodes)),
            "all_xml_status_valid": all(doc_info[u]["status"] == "Valid" for u in nodes),
            "docs_with_eu_references": sum(1 for u in nodes if doc_info[u]["euReferences"]),
            "out_of_corpus_meta_refs_total": sum(out_of_corpus_meta.values()),
            "out_of_corpus_meta_refs_by_kind": dict(sorted(out_of_corpus_meta_by_kind.items())),
            "out_of_corpus_meta_refs_by_kind_and_srcDocType": {
                f"{k[0]}:{k[1]}": v for k, v in sorted(out_of_corpus_meta.items())
            },
        },
        "territorial_homonymy_audit": territorial_homonymy_audit,
        "artifact_impact_audit": artifact_impact,
        "parser_misattributions_removed_in_cleaned_layers": misattribution_removed_count,
        "layers": {
            "L1_meta_all": sum_l1_all,
            "L1_meta_concerns": sum_l1_concerns,
            "L1_meta_change": sum_l1_change,
            "L1_meta_excepted": sum_l1_excepted,
            "L2_extRefs": sum_l2,
            "L2_extRefs_no_artifact": sum_l2_no_art,
            "L2_extRefs_cleaned_DK_no_artifact": sum_l2_clean,
            "L2_extRefs_primary_statutes_only": sum_l2_prim,
            "L2_extRefs_primary_statutes_cleaned": sum_l2_prim_clean,
            "Combined_substantive_L1concerns_plus_L2": sum_sub,
            "Combined_substantive_no_artifact": sum_sub_no_art,
            "Combined_substantive_cleaned_DK_no_artifact": sum_sub_clean,
            "Combined_all_L1all_plus_L2": sum_full,
        },
        "pagerank_top_25": {
            "L2_extRefs": fmt_pr(pr_l2, adj_l2),
            "L2_extRefs_cleaned_DK_no_artifact": fmt_pr(pr_l2_clean, adj_l2_clean),
            "L2_extRefs_primary_statutes_only": fmt_pr(pr_l2_prim, adj_l2_prim),
            "Combined_substantive_L1concerns_plus_L2": fmt_pr(pr_sub, adj_substantive),
            "Combined_substantive_cleaned_DK_no_artifact": fmt_pr(pr_sub_clean, adj_sub_clean),
        },
        "pagerank_hub_lookup": pagerank_hub_lookup,
        "scc_and_cycles_summary": scc_details,
        "bowtie_decomposition": bowtie,
        "longest_citation_chains": chains,
        "regulatory_comprehension_depth_BEKH": {
            "L2_extRefs_all_8446_BEKH": comp_l2_all_bek,
            "L2_extRefs_parsed_BEKH_only": comp_l2_parsed_bek,
            "Combined_substantive_all_8446_BEKH": comp_sub_all_bek,
            "Combined_substantive_parsed_BEKH_only": comp_sub_parsed_bek,
            "Combined_substantive_cleaned_parsed_BEKH_only": comp_sub_clean_parsed_bek,
        },
        "per_ministry_complexity": {
            "methodology_note": (
                "Metrics are normalized on text-parsed instruments (xml + html_fallback with activeParas > 0) "
                "for density and comprehension calculations, because pre-2008 html_unparsed/stub documents have 0 extracted "
                "paragraphs/citations. Active ministries (>=50 instruments, 21 ministries) are separated from legacy/residual "
                "historical ressort tags (<50 instruments, 11 tags). No error/fault rankings are reported here."
            ),
            "active_ministries_count": sum(1 for m in ministry_metrics if m["tier"] == "active_ministry"),
            "legacy_ressort_tags_count": sum(1 for m in ministry_metrics if m["tier"] != "active_ministry"),
            "ministries": ministry_metrics,
        },
    }

    out_path = OUT_DIR / "graph_metrics.json"
    with open(out_path, "w", encoding="utf-8") as f:
        json.dump(metrics, f, ensure_ascii=False, indent=2)
    print(f"Wrote {out_path} ({out_path.stat().st_size / 1024:.1f} KB) in {time.time() - t0:.2f}s total.")


if __name__ == "__main__":
    main()
