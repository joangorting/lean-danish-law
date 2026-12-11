#!/usr/bin/env python3
"""
Step 2(b): Deterministic Lean 4 Module Generator for all Bill Amendment Sections
across the frozen 10-bill Folketinget corpus.

Reads read-only inputs:
  - <BILLS_DIR>/*.xml
  - data/parsed_tier2.json (via CorpusIndex)

Generates ONLY inside:
  - <BUILD_DIR>/lean/StkRewrite/Bills/<Bill>_Sec<N>.lean (one module per structural bill amendment section)
  - <BUILD_DIR>/lean/StkRewrite.lean
  - <BUILD_DIR>/lean/tamper_tests/Tamper*.lean (6 negative-control tamper tests)
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path
from typing import Any

BUILD_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(BUILD_DIR.parent))
import common

BILLS_DIR = common.get_bills_cache_dir()
LEAN_DIR = common.REPO_ROOT / "StkRewrite"
BILLS_LEAN_DIR = LEAN_DIR / "StkRewrite" / "Bills"
TAMPER_DIR = LEAN_DIR / "tamper_tests"

sys.path.insert(0, str(BUILD_DIR))

import lsf_linter_v2 as linter  # self-contained Track 7 XML parser + CorpusIndex
from address_map import AddrDomain, AddressMap, LeanOpRecord, encode_para_id


def _fmt_addr_list(addrs: list[tuple[int, int]]) -> str:
    if not addrs:
        return "[]"
    chunks: list[str] = []
    for i in range(0, len(addrs), 8):
        line = ", ".join(f"({p}, {s})" for p, s in addrs[i : i + 8])
        chunks.append("    " + line)
    return "[\n" + ",\n".join(chunks) + "\n  ]"


def _fmt_lean_op(op: LeanOpRecord, trailing_comma: bool) -> str:
    comma = "," if trailing_comma else ""
    k = op.kind
    p = op.params
    if k == "stkShiftRange":
        pid = encode_para_id(p["para"])
        return f".stkShiftRange {pid} {p['oldStart']} {p['oldEnd']} {p['newStart']} {p['newEnd']}{comma}  -- nr.{op.nr} § {p['para']}: {op.raw}"
    if k == "stkShiftPair":
        pid = encode_para_id(p["para"])
        return f".stkShiftPair {pid} {p['oldA']} {p['oldB']} {p['newA']} {p['newB']}{comma}  -- nr.{op.nr} § {p['para']}: {op.raw}"
    if k == "stkShiftList":
        pid = encode_para_id(p["para"])
        pairs_s = ", ".join(f"({o}, {n})" for o, n in p["pairs"])
        return f".stkShiftList {pid} [{pairs_s}]{comma}  -- nr.{op.nr} § {p['para']}: {op.raw}"
    if k == "stkShiftSingle":
        pid = encode_para_id(p["para"])
        return f".stkShiftSingle {pid} {p['oldStk']} {p['newStk']}{comma}  -- nr.{op.nr} § {p['para']}: {op.raw}"
    if k == "stkInsert":
        pid = encode_para_id(p["para"])
        stks = ", ".join(str(x) for x in p["newStks"])
        return f".stkInsert {pid} [{stks}]{comma}  -- nr.{op.nr} § {p['para']}"
    if k == "stkRepeal":
        pid = encode_para_id(p["para"])
        stks = ", ".join(str(x) for x in p["stks"])
        return f".stkRepeal {pid} [{stks}]{comma}  -- nr.{op.nr} § {p['para']}"
    if k == "paraRepeal":
        pids = ", ".join(str(encode_para_id(pk)) for pk in p["paras"])
        return f".paraRepeal [{pids}]{comma}  -- nr.{op.nr} repeal §§ {', '.join(p['paras'])}"
    if k == "paraRepealAndInsert":
        rpids = ", ".join(str(encode_para_id(pk)) for pk in p["repealedParas"])
        iaddrs = ", ".join(f"({encode_para_id(pk)}, {s})" for pk, s in p["insertedAddrs"])
        return f".paraRepealAndInsert [{rpids}] [{iaddrs}]{comma}  -- nr.{op.nr}"
    if k == "paraInsert":
        iaddrs = ", ".join(f"({encode_para_id(pk)}, {s})" for pk, s in p["insertedAddrs"])
        return f".paraInsert [{iaddrs}]{comma}  -- nr.{op.nr}"
    raise ValueError(f"Unknown Lean op kind: {k}")


def _safe_ident(s: str) -> str:
    return re.sub(r"[^A-Za-z0-9_]", "_", s)


def generate_bill_module(
    bill_accn: str,
    bill_no: str,
    bill_sec: str,
    target_accn: str,
    target_name: str,
    amap: AddressMap,
) -> tuple[str, str, dict[str, Any]]:
    """Return (module_name, lean_source, metadata) for one bill amendment section."""
    sec_clean = _safe_ident(bill_sec)
    bill_short = bill_accn.replace("202612", "")  # e.g. L00089
    mod_name = f"{bill_short}_Sec{sec_clean}"
    ns = f"StkRewrite.Bills.{mod_name}"

    scope = amap.touched_structural_paras
    base_addrs_sorted = sorted(
        [(encode_para_id(pk), s) for (pk, s) in amap.pre_map if pk in scope],
        key=lambda x: (x[0], x[1]),
    )
    inferred_post_lbk_addrs = sorted(
        [
            {"para": pk, "stk": s, "addr": [encode_para_id(pk), s]}
            for (pk, s), pm in amap.pre_map.items()
            if pk in scope and pm.inferred_post_lbk
        ],
        key=lambda x: (x["addr"][0], x["addr"][1]),
    )
    provenance_note = ""
    if inferred_post_lbk_addrs:
        items_str = ", ".join(
            f"§ {x['para']}, stk. {x['stk']} = ({x['addr'][0]}, {x['addr'][1]})"
            for x in inferred_post_lbk_addrs
        )
        provenance_note = (
            f"\n  PROVENANCE NOTE (post-LBK inference): {len(inferred_post_lbk_addrs)} base address(es) "
            f"not present in frozen LBK XML snapshot were inferred from post-LBK amending acts: {items_str}."
        )

    surviving_img_sorted: list[tuple[int, int]] = []
    for (pk, s) in sorted(
        [a for a in amap.pre_map if a[0] in scope],
        key=lambda a: (encode_para_id(a[0]), a[1]),
    ):
        pm = amap.pre_map[(pk, s)]
        if pm.domain in (AddrDomain.UNCHANGED, AddrDomain.SHIFTED) and pm.post is not None:
            surviving_img_sorted.append((encode_para_id(pm.post[0]), pm.post[1]))

    ops_lines = "\n".join(
        f"    {_fmt_lean_op(op, idx < len(amap.lean_ops) - 1)}"
        for idx, op in enumerate(amap.lean_ops)
    )
    ops_block = "[\n" + ops_lines + "\n  ]" if amap.lean_ops else "[]"

    # Generate per-shift spot theorems proving exact final status of every shifted pre-bill stk
    spot_theorems: list[str] = []
    seen_thm: set[str] = set()
    for ev in amap.shift_events:
        pid = encode_para_id(ev.para)
        p_id_s = _safe_ident(ev.para)
        for old_s in sorted(ev.explicit_map.keys()):
            pm = amap.pre_map.get((ev.para, old_s))
            if pm is None:
                continue
            thm_name = f"shift_nr{ev.nr}_p{p_id_s}_stk{old_s}"
            if thm_name in seen_thm:
                continue
            seen_thm.add(thm_name)
            if pm.domain == AddrDomain.SHIFTED and pm.post is not None:
                dst_p = encode_para_id(pm.post[0])
                dst_s = pm.post[1]
                delta = dst_s - old_s
                delta_str = f"({delta})" if delta < 0 else str(delta)
                spot_theorems.append(
                    f"/-- {ev.construct}: § {ev.para}, stk. {old_s} -> stk. {dst_s} ({ev.raw}) -/\n"
                    f"theorem {thm_name} :\n"
                    f"    finalState.mapPre ({pid}, {old_s}) = .shifted ({dst_p}, {dst_s}) {delta_str} := by\n"
                    f"  decide"
                )
            elif pm.domain == AddrDomain.REPEALED:
                spot_theorems.append(
                    f"/-- Chained shift + repeal: § {ev.para}, pre stk. {old_s} -> repealed (nr.{pm.repealed_by_nr}) -/\n"
                    f"theorem {thm_name}_repealed :\n"
                    f"    finalState.mapPre ({pid}, {old_s}) = .repealed := by\n"
                    f"  decide"
                )

    # Extra postExists theorems for combined repeal-and-insert paragraphs (e.g. L 106 § 4 nr. 61 §§ 15 a-15 h)
    for op in amap.lean_ops:
        if op.kind == "paraRepealAndInsert" and len(op.params["insertedAddrs"]) >= 2:
            seen_p: set[str] = set()
            for pk, s in op.params["insertedAddrs"]:
                if s == 1 and pk not in seen_p:
                    seen_p.add(pk)
                    pid = encode_para_id(pk)
                    thm_name = f"replace_insert_nr{op.nr}_p{_safe_ident(pk)}_exists"
                    if thm_name not in seen_thm:
                        seen_thm.add(thm_name)
                        spot_theorems.append(
                            f"/-- Repeal-and-insert nr.{op.nr}: § {pk}, stk. 1 exists in post-bill state -/\n"
                            f"theorem {thm_name} :\n"
                            f"    postExists finalState ({pid}, 1) = true := by\n"
                            f"  decide"
                        )

    spots_block = "\n\n".join(spot_theorems)
    if spots_block:
        spots_block = "\n\n" + spots_block

    lean_src = f"""/-
  StkRewrite/Bills/{mod_name}.lean
  Auto-generated from {bill_accn}.xml ({bill_no} § {bill_sec} -> {target_accn} {target_name})
  Core Lean 4 v4.33.1 — zero Mathlib, zero sorry, zero native_decide.{provenance_note}
-/
import StkRewrite.Core

namespace {ns}

open StkRewrite

def baseAddrs : List Addr :=
  {_fmt_addr_list(base_addrs_sorted)}

def ops : List RewriteOp :=
  {ops_block}

def finalState : AddressState :=
  applyOps baseAddrs ops

def expectedSurvivingImage : List Addr :=
  {_fmt_addr_list(surviving_img_sorted)}

theorem ops_well_formed :
    opsWellFormed ops = true := by
  decide

theorem surviving_injective :
    survivingInjective finalState = true := by
  decide

theorem surviving_injective_prop :
    ∀ a ∈ survivingPre finalState, ∀ b ∈ survivingPre finalState,
      destOf (finalState.mapPre a) = destOf (finalState.mapPre b) → a = b :=
  survivingInjective_sound finalState surviving_injective

theorem exact_surviving_image :
    hasExpectedImage finalState expectedSurvivingImage = true := by
  decide

theorem inserted_disjoint :
    insertedDisjoint finalState = true := by
  decide

theorem inserted_disjoint_prop :
    ∀ a ∈ survivingImage finalState, ∀ b ∈ finalState.inserted, a ≠ b :=
  insertedDisjoint_sound finalState inserted_disjoint

theorem post_space_valid :
    postAddressSpaceValid finalState = true := by
  decide{spots_block}

end {ns}
"""
    meta = {
        "module": mod_name,
        "bill_accn": bill_accn,
        "bill_no": bill_no,
        "bill_section": bill_sec,
        "target_accn": target_accn,
        "target_name": target_name,
        "base_addrs_count": len(base_addrs_sorted),
        "inferred_post_lbk_addrs": inferred_post_lbk_addrs,
        "ops_count": len(amap.lean_ops),
        "shifts_count": len(amap.shift_events),
        "surviving_image_count": len(surviving_img_sorted),
        "inserted_count": sum(1 for a in amap.inserted if a[0] in scope),
        "spot_theorems_count": len(spot_theorems),
    }
    return mod_name, lean_src, meta


def write_tamper_tests() -> list[dict[str, str]]:
    """Create 9 standalone Lean 4 negative-control tamper files that MUST fail compilation."""
    TAMPER_DIR.mkdir(parents=True, exist_ok=True)
    tampers = [
        (
            "Tamper1_WrongDelta.lean",
            "Wrong shift delta on L 89 § 7 nr. 6 (Stk. 3 til 5 -> 5 til 7 instead of 4 til 6)",
            """import StkRewrite.Bills.L00089_Sec7

open StkRewrite

-- TAMPER: claim wrong delta (+2 instead of +1) on L 89 § 7 nr. 6 (§ 93, stk. 3 -> stk. 5)
def wrongOps : List RewriteOp :=
  [ .stkShiftRange 2976 3 5 5 7,
    .stkInsert 2976 [3] ]

def wrongState : AddressState :=
  applyOps StkRewrite.Bills.L00089_Sec7.baseAddrs wrongOps

-- MUST FAIL: surviving image does not match the true expected image of L 89 § 7
theorem tamper_wrong_delta :
    hasExpectedImage wrongState StkRewrite.Bills.L00089_Sec7.expectedSurvivingImage = true := by
  decide
""",
        ),
        (
            "Tamper2_DroppedMapping.lean",
            "Dropped mapping in L 106 § 4 nr. 46 (Stk. 6 og 7 -> 2 og 3 drops stk. 7 -> stk. 3)",
            """import StkRewrite.Bills.L00106_Sec4

open StkRewrite

-- TAMPER: drop stk. 7 -> stk. 3 from § 12 (paraId 384) by only shifting stk. 6 -> stk. 2
def base12 : List Addr := [(384, 1), (384, 2), (384, 3), (384, 4), (384, 5), (384, 6), (384, 7)]

def droppedOps : List RewriteOp :=
  [ .stkRepeal 384 [2, 3, 4, 5],
    .stkShiftSingle 384 6 2 ]  -- DROPPED stk. 7 -> stk. 3!

def droppedState : AddressState :=
  applyOps base12 droppedOps

-- MUST FAIL: expected surviving image for § 12 is [(384,1), (384,2), (384,3)], not [(384,1), (384,2), (384,7)]
theorem tamper_dropped_mapping :
    hasExpectedImage droppedState [(384, 1), (384, 2), (384, 3)] = true := by
  decide
""",
        ),
        (
            "Tamper3_CollisionInsertWithoutShift.lean",
            "Inserting stk. 3 without shifting existing stk. 3 creates a post-bill address collision",
            """import StkRewrite.Core

open StkRewrite

-- TAMPER: insert stk. 3 into § 93 (paraId 2976) WITHOUT shifting existing stk. 3-5
def base93 : List Addr := [(2976, 1), (2976, 2), (2976, 3), (2976, 4), (2976, 5)]

def collidingState : AddressState :=
  applyOps base93 [ .stkInsert 2976 [3] ]

-- MUST FAIL: inserted (2976, 3) collides with surviving (2976, 3)
theorem tamper_collision_disjoint :
    insertedDisjoint collidingState = true := by
  decide
""",
        ),
        (
            "Tamper4_NonInjectivePairShift.lean",
            "Pair shift collapsing stk. 6 and stk. 7 both onto stk. 2 violates survivingInjective",
            """import StkRewrite.Core

open StkRewrite

-- TAMPER: non-injective shift mapping both stk. 6 and stk. 7 to stk. 2
def base12 : List Addr := [(384, 1), (384, 2), (384, 3), (384, 4), (384, 5), (384, 6), (384, 7)]

def nonInjState : AddressState :=
  applyOps base12
    [ .stkRepeal 384 [2, 3, 4, 5],
      .stkShiftPair 384 6 7 2 2 ]

-- MUST FAIL: two distinct surviving addresses map to (384, 2)
theorem tamper_non_injective :
    survivingInjective nonInjState = true := by
  decide
""",
        ),
        (
            "Tamper5_PureRepealMisclassification.lean",
            "Misclassifying L 106 § 4 nr. 61 (§§ 15 a og 15 b ophæves og i stedet indsættes) as pure paraRepeal",
            """import StkRewrite.Core

open StkRewrite

-- TAMPER: model L 106 § 4 nr. 61 as pure paraRepeal (the exact Phase A Track 2 bug!)
-- § 15 a = 15*32 + 1 = 481, § 15 b = 15*32 + 2 = 482
def base15 : List Addr := [(481, 1), (481, 2), (482, 1)]

def misclassifiedState : AddressState :=
  applyOps base15 [ .paraRepeal [481, 482] ]

-- MUST FAIL: under pure paraRepeal, § 15 b (482, 1) does NOT exist in post-bill state!
theorem tamper_misclassified_repeal_and_insert :
    postExists misclassifiedState (482, 1) = true := by
  decide
""",
        ),
        (
            "Tamper6_WrongCompositionOrder.lean",
            "Applying L 106 § 3 nr. 7 repeal of stk. 12 BEFORE nr. 6 shift leaves stk. 12 alive instead of repealed",
            """import StkRewrite.Bills.L00106_Sec3

open StkRewrite

-- TAMPER: apply nr. 7 (repeal current stk. 12) BEFORE nr. 6 (repeal 5,6 and shift 7-14 -> 5-12)
-- § 193 = 193 * 32 = 6176
def base193 : List Addr :=
  [(6176, 1), (6176, 2), (6176, 3), (6176, 4), (6176, 5), (6176, 6), (6176, 7),
   (6176, 8), (6176, 9), (6176, 10), (6176, 11), (6176, 12), (6176, 13), (6176, 14)]

def wrongOrderState : AddressState :=
  applyOps base193
    [ .stkRepeal 6176 [12],
      .stkRepeal 6176 [5, 6],
      .stkShiftRange 6176 7 14 5 12 ]

-- MUST FAIL: pre-bill stk. 14 was NOT repealed (it shifted to stk. 12), while pre-bill stk. 12 was wrongly repealed!
theorem tamper_wrong_composition_order :
    wrongOrderState.mapPre (6176, 14) = .repealed := by
  decide
""",
        ),
        (
            "Tamper7_MalformedRangeShift.lean",
            "Malformed range shift with mismatched span length (Stk. 3-5 -> 4-99) violates opWellFormed",
            """import StkRewrite.Core

open StkRewrite

-- TAMPER: mismatched range span length (oldEnd - oldStart = 2 != newEnd - newStart = 95)
def badOp : RewriteOp := .stkShiftRange 2976 3 5 4 99

-- MUST FAIL: opWellFormed enforces oldStart <= oldEnd /\\ newStart <= newEnd /\\ oldEnd - oldStart = newEnd - newStart
theorem tamper_malformed_range_shift :
    opWellFormed badOp = true := by
  decide
""",
        ),
        (
            "Tamper8_DuplicateBaseAddrs.lean",
            "Duplicate base addresses in AddressState violate postAddressSpaceValid (listNodup baseAddrs)",
            """import StkRewrite.Core

open StkRewrite

-- TAMPER: duplicate pre-bill address (2976, 3) in baseAddrs
def dupBase : List Addr := [(2976, 1), (2976, 2), (2976, 3), (2976, 3)]

def dupState : AddressState :=
  applyOps dupBase []

-- MUST FAIL: postAddressSpaceValid enforces listNodup st.baseAddrs
theorem tamper_duplicate_base_addrs :
    postAddressSpaceValid dupState = true := by
  decide
""",
        ),
        (
            "Tamper9_ZeroSubsectionShift.lean",
            "Zero subsection target (Stk. 1-2 -> 0-1) violates opWellFormed positive subsection guard (stk >= 1)",
            """import StkRewrite.Core

open StkRewrite

-- TAMPER: zero subsection target (`Stk. 1-2 bliver herefter stk. 0-1.`)
def badZeroShift : RewriteOp := .stkShiftRange 32 1 2 0 1

-- MUST FAIL: opWellFormed enforces positive subsection numbers (1 <= oldStart and 1 <= newStart)
theorem tamper_zero_subsection_shift :
    opWellFormed badZeroShift = true := by
  decide
""",
        ),
    ]
    records: list[dict[str, str]] = []
    for fname, desc, content in tampers:
        p = TAMPER_DIR / fname
        p.write_text(content, encoding="utf-8")
        records.append({"file": p.relative_to(common.REPO_ROOT).as_posix(), "name": fname, "description": desc})
    return records


def main() -> None:
    BILLS_LEAN_DIR.mkdir(parents=True, exist_ok=True)
    # Clean any stale generated bill modules
    for old in BILLS_LEAN_DIR.glob("*.lean"):
        old.unlink()

    corpus = linter.CorpusIndex()
    modules: list[dict[str, Any]] = []

    for xml_path in sorted(BILLS_DIR.glob("*.xml")):
        bill = linter.parse_lsf_xml(xml_path, corpus)
        bill_accn = xml_path.stem
        bill_no = bill["meta"].get("bill_number") or bill_accn.replace("202612L000", "L ").replace("202612L00", "L ")
        for asec in bill["amending_sections"]:
            t_accn = asec["target_accn"]
            if not t_accn or t_accn not in corpus.docs_by_accn:
                continue
            tdoc = corpus.docs_by_accn[t_accn]
            base_paras = tdoc.get("paras", {})
            amap = AddressMap(base_paras).apply_amendments(asec["amendments"])
            if not amap.lean_ops:
                continue
            inv = amap.verify_invariants(scope_paras=amap.touched_structural_paras)
            if not inv["all_invariants_hold"]:
                raise RuntimeError(f"AddressMap invariant failed for {bill_accn} § {asec['bill_section']}: {inv}")
            mod_name, src, meta = generate_bill_module(
                bill_accn=bill_accn,
                bill_no=bill_no,
                bill_sec=asec["bill_section"],
                target_accn=t_accn,
                target_name=tdoc.get("shortName") or t_accn,
                amap=amap,
            )
            (BILLS_LEAN_DIR / f"{mod_name}.lean").write_text(src, encoding="utf-8")
            modules.append(meta)

    # Generate root StkRewrite.lean importing Core + all bill modules
    imports = ["import StkRewrite.Core"] + [
        f"import StkRewrite.Bills.{m['module']}" for m in modules
    ]
    root_src = "\n".join(imports) + "\n\n-- Axiom audit targets (core theorems + representative bill modules)\n"
    root_src += "#print axioms StkRewrite.survivingInjective_sound\n"
    root_src += "#print axioms StkRewrite.insertedDisjoint_sound\n"
    root_src += "#print axioms StkRewrite.stkShiftRange_injective\n"
    root_src += "#print axioms StkRewrite.stkShiftRange_bounds\n"
    root_src += "#print axioms StkRewrite.stkShiftPair_injective\n"
    root_src += "#print axioms StkRewrite.stkShiftSingle_maps\n"
    root_src += "#print axioms StkRewrite.paraRepealAndInsert_preserves_inserted\n"
    root_src += "#print axioms StkRewrite.Bills.L00089_Sec7.surviving_injective_prop\n"
    root_src += "#print axioms StkRewrite.Bills.L00106_Sec4.surviving_injective_prop\n"
    root_src += "#print axioms StkRewrite.Bills.L00106_Sec3.surviving_injective_prop\n"
    (LEAN_DIR / "StkRewrite.lean").write_text(root_src, encoding="utf-8")

    tampers = write_tamper_tests()

    manifest = {
        "lean_modules_generated": len(modules),
        "total_ops": sum(m["ops_count"] for m in modules),
        "total_shifts": sum(m["shifts_count"] for m in modules),
        "total_spot_theorems": sum(m["spot_theorems_count"] for m in modules),
        "modules": modules,
        "tamper_tests": tampers,
    }
    (common.RESULTS_V2_DIR / "stk_rewrite_manifest.json").write_text(
        json.dumps(manifest, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
    )
    print(f"Generated {len(modules)} Lean bill section modules + {len(tampers)} tamper tests.")
    print(f"Total ops={manifest['total_ops']}, shifts={manifest['total_shifts']}, spot_theorems={manifest['total_spot_theorems']}")


if __name__ == "__main__":
    main()
