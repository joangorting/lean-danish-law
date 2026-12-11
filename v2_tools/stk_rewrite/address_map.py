#!/usr/bin/env python3
"""
Step 2(a): Formal Stk.-Renumbering Rewrite Engine (`AddressMap`) for Danish Legislation.

Implements a total, compositional address map on `(para, stk)` addresses with four
explicit domain statuses:
  - UNCHANGED: pre-bill (para, stk) survives at the same address
  - SHIFTED:   pre-bill (para, stk) survives at a shifted address (delta or explicit map)
  - REPEALED:  pre-bill (para, stk) is repealed (directly or after prior shift)
  - INSERTED:  post-bill (para, stk) is newly created by insertion / repeal-and-insert

Semantics mirror the Core Lean 4 specification in `lean/StkRewrite/Core.lean` 1:1.
"""
from __future__ import annotations

import re
from collections import defaultdict
from dataclasses import dataclass, field
from enum import Enum
from typing import Any

from grammar_catalogue import (
    RE_DER_BLIVER_STK,
    RE_STK_DASH_RANGE,
    RE_STK_LIST_OG,
    RE_STK_PAIR,
    RE_STK_SINGLE,
    RE_STK_TIL_RANGE,
    parse_der_bliver_pairs,
    parse_og_int_list,
)

Addr = tuple[str, int]  # (canonical para_key, stk >= 1)


class AddrDomain(str, Enum):
    UNCHANGED = "unchanged"
    SHIFTED = "shifted"
    REPEALED = "repealed"
    INSERTED = "inserted"


_LETTER_TO_IDX: dict[str, int] = {
    chr(ord("a") + i): i + 1 for i in range(26)
}
_LETTER_TO_IDX.update({"æ": 27, "ø": 28, "å": 29})
_IDX_TO_LETTER: dict[int, str] = {v: k for k, v in _LETTER_TO_IDX.items()}


def encode_para_id(para_key: str) -> int:
    """Injective Nat encoding of canonical Danish para_key ('15 a' -> 15*32 + 1)."""
    m = re.match(r"^(\d+)(?:\s*([a-zæøå]))?$", para_key.strip().lower())
    if not m:
        raise ValueError(f"Non-canonical para_key: {para_key!r}")
    num = int(m.group(1))
    let = m.group(2)
    return num * 32 + (_LETTER_TO_IDX[let] if let else 0)


def decode_para_id(pid: int) -> str:
    """Inverse of encode_para_id."""
    num, rem = divmod(pid, 32)
    if rem == 0:
        return str(num)
    return f"{num} {_IDX_TO_LETTER[rem]}"


def parse_stk_shift_clause(text: str) -> dict[str, Any] | None:
    """
    Parse every well-formed Danish Stk.-renumbering construct:
      - 'Stk. X, Y og Z bliver herefter stk. A, B og C' (STK_SHIFT_LIST_OG)
      - 'Stk. X og Y bliver herefter stk. Z og W'       (STK_SHIFT_PAIR_OG)
      - 'Stk. X til Y bliver herefter stk. Z til W'     (STK_SHIFT_RANGE_TIL)
      - 'Stk. X-Y bliver herefter stk. Z-W'             (STK_SHIFT_RANGE_DASH)
      - 'Stk. X bliver herefter stk. Y'                 (STK_SHIFT_SINGLE)

    Enforces strict well-formedness:
      - Range shifts require `old_start <= old_end`, `new_start <= new_end`,
        and `(old_end - old_start) == (new_end - new_start)`.
      - Pair/list shifts require equal arity and distinct source/target stks.
    Malformed shift clauses return `None` instead of building a silently wrong map.
    """
    if not text:
        return None
    if m := RE_STK_LIST_OG.search(text):
        olds = parse_og_int_list(m.group(1))
        news = parse_og_int_list(m.group(2))
        if (
            len(olds) < 3
            or len(olds) != len(news)
            or any(x < 1 for x in olds)
            or any(x < 1 for x in news)
            or len(set(olds)) != len(olds)
            or len(set(news)) != len(news)
        ):
            return None
        pairs = list(zip(olds, news))
        return {
            "construct": "STK_SHIFT_LIST_OG",
            "old_start": min(olds),
            "old_end": max(olds),
            "new_start": min(news),
            "new_end": max(news),
            "explicit_map": dict(pairs),
            "explicit_pairs": pairs,
            "old_list": olds,
            "new_list": news,
            "delta": news[0] - olds[0],
            "raw": m.group(0).rstrip("."),
        }
    if m := RE_STK_PAIR.search(text):
        oa, ob, na, nb = map(int, m.groups())
        if oa < 1 or ob < 1 or na < 1 or nb < 1 or oa == ob or na == nb:
            return None
        return {
            "construct": "STK_SHIFT_PAIR_OG",
            "old_start": min(oa, ob),
            "old_end": max(oa, ob),
            "new_start": min(na, nb),
            "new_end": max(na, nb),
            "explicit_map": {oa: na, ob: nb},
            "old_pair": (oa, ob),
            "new_pair": (na, nb),
            "delta": na - oa,
            "raw": m.group(0).rstrip("."),
        }
    if m := RE_STK_TIL_RANGE.search(text):
        os_, oe, ns, ne = map(int, m.groups())
        if not (1 <= os_ <= oe and 1 <= ns <= ne and (oe - os_) == (ne - ns)):
            return None
        return {
            "construct": "STK_SHIFT_RANGE_TIL",
            "old_start": os_,
            "old_end": oe,
            "new_start": ns,
            "new_end": ne,
            "explicit_map": {s: ns + (s - os_) for s in range(os_, oe + 1)},
            "delta": ns - os_,
            "raw": m.group(0).rstrip("."),
        }
    if m := RE_STK_DASH_RANGE.search(text):
        os_, oe, ns, ne = map(int, m.groups())
        if not (1 <= os_ <= oe and 1 <= ns <= ne and (oe - os_) == (ne - ns)):
            return None
        return {
            "construct": "STK_SHIFT_RANGE_DASH",
            "old_start": os_,
            "old_end": oe,
            "new_start": ns,
            "new_end": ne,
            "explicit_map": {s: ns + (s - os_) for s in range(os_, oe + 1)},
            "delta": ns - os_,
            "raw": m.group(0).rstrip("."),
        }
    if m := RE_STK_SINGLE.search(text):
        o, n = map(int, m.groups())
        if o < 1 or n < 1:
            return None
        return {
            "construct": "STK_SHIFT_SINGLE",
            "old_start": o,
            "old_end": o,
            "new_start": n,
            "new_end": n,
            "explicit_map": {o: n},
            "delta": n - o,
            "raw": m.group(0).rstrip("."),
        }
    return None


@dataclass
class ShiftEvent:
    nr: int
    para: str
    construct: str
    old_start: int
    old_end: int
    new_start: int
    new_end: int
    delta: int
    explicit_map: dict[int, int]
    raw: str


@dataclass
class PreMapping:
    pre: Addr
    domain: AddrDomain  # UNCHANGED, SHIFTED, or REPEALED
    post: Addr | None
    delta: int | None = None
    explicit_target: int | None = None
    inferred_post_lbk: bool = False
    repealed_by_nr: int | None = None
    shift_events: list[ShiftEvent] = field(default_factory=list)


@dataclass
class InsertedAddr:
    post: Addr
    inserted_by_nr: int
    construct: str
    domain: AddrDomain = AddrDomain.INSERTED


@dataclass
class LeanOpRecord:
    """Normalized structural rewrite operation mirroring Lean 4 `StkRewrite.RewriteOp`."""
    kind: str  # stkShiftRange | stkShiftPair | stkShiftSingle | stkInsert | stkRepeal | paraRepeal | paraRepealAndInsert | paraInsert | paraReplace
    nr: int
    params: dict[str, Any]
    raw: str = ""


class AddressMap:
    """
    Total compositional map on `(para, stk)` statutory addresses.

    Tracks:
      - Pre-bill address space -> {UNCHANGED, SHIFTED, REPEALED}
      - Newly inserted post-bill addresses -> {INSERTED}
      - Exact `(para, stk)` amended-in-place addresses (for per-address shift closure)
      - Ordered normalized `LeanOpRecord`s for 1:1 Lean 4 formal verification
    """

    def __init__(self, base_paras: dict[str, dict[str, Any]]):
        self.base_paras: dict[str, dict[str, Any]] = {
            k: {
                "status": v.get("status", "active"),
                "maxStk": int(v.get("maxStk", 0)),
                "repealedStks": list(v.get("repealedStks", [])),
            }
            for k, v in base_paras.items()
        }
        # Pre-bill active addresses
        self.pre_map: dict[Addr, PreMapping] = {}
        for pk, pinfo in self.base_paras.items():
            if pinfo["status"] == "active" and pinfo["maxStk"] > 0:
                rep = set(pinfo["repealedStks"])
                for s in range(1, pinfo["maxStk"] + 1):
                    if s not in rep:
                        self.pre_map[(pk, s)] = PreMapping(
                            pre=(pk, s),
                            domain=AddrDomain.UNCHANGED,
                            post=(pk, s),
                            delta=0,
                        )

        self.inserted: dict[Addr, InsertedAddr] = {}
        self.shift_events: list[ShiftEvent] = []
        self.lean_ops: list[LeanOpRecord] = []
        self.touched_structural_paras: set[str] = set()

        # Metadata for linter integration & per-(para, stk) suppression
        self.inserted_paras: set[str] = set()
        self.repealed_paras: set[str] = set()  # NET repealed paras (replaced paras excluded!)
        self.modified_paras: set[str] = set()
        self.repealed_stks_pre: dict[str, set[int]] = defaultdict(set)
        self.created_before_nr: dict[str, int] = {}
        self.created_stk_before_nr: dict[str, dict[int, int]] = defaultdict(dict)

        # Per-(para, stk) amendment tracking for shift-closure suppression
        self.whole_para_replaced_or_repealed: set[str] = set()
        self.amended_para_stks: set[Addr] = set()
        self.amended_para_all_stks: set[str] = set()
        self.amendments_by_addr: dict[Addr, list[dict[str, Any]]] = defaultdict(list)

        # Continuation consistency audit ("I § X, stk. Y, der bliver stk. Z")
        self.der_bliver_checks: list[dict[str, Any]] = []
        self._seen_der_bliver_keys: set[tuple[int, str, int, int]] = set()

    def _ensure_pre_addr(self, para: str, stk: int) -> None:
        """
        Extend pre-bill domain when post-LBK amending acts added stks before this bill
        (e.g. L 82 § 3 nr. 2 shifting Stk. 6 og 7 when 2024 LBK had maxStk=6).
        """
        if stk <= 0:
            return
        if (para, stk) not in self.pre_map:
            self.pre_map[(para, stk)] = PreMapping(
                pre=(para, stk),
                domain=AddrDomain.UNCHANGED,
                post=(para, stk),
                delta=0,
                inferred_post_lbk=True,
            )

    def _current_post_to_pre(self, para: str, cur_stk: int) -> Addr | None:
        """Find the pre-bill address currently mapped to (para, cur_stk), if any."""
        for pre_addr, pm in self.pre_map.items():
            if pm.domain in (AddrDomain.UNCHANGED, AddrDomain.SHIFTED) and pm.post == (para, cur_stk):
                return pre_addr
        return None

    def _record_der_bliver_check(
        self,
        nr: int,
        para: str,
        pre_stk: int,
        claimed_becomes_stk: int,
        actual_current_stk: int,
        raw: str,
    ) -> None:
        key = (nr, para, pre_stk, claimed_becomes_stk)
        if key in self._seen_der_bliver_keys:
            return
        self._seen_der_bliver_keys.add(key)
        self.der_bliver_checks.append({
            "nr": nr,
            "para": para,
            "pre_stk": pre_stk,
            "claimed_becomes_stk": claimed_becomes_stk,
            "actual_current_stk": actual_current_stk,
            "match": actual_current_stk == claimed_becomes_stk,
            "raw": raw,
        })

    def _apply_shift_clause(self, nr: int, para: str, sh: dict[str, Any]) -> None:
        """Apply a Stk.-renumbering shift to currently surviving addresses of `para`."""
        construct = sh["construct"]
        explicit_map: dict[int, int] = dict(sh["explicit_map"])
        if not explicit_map:
            raise ValueError(f"Empty shift map for § {para} nr.{nr}: {sh}")
        if len(set(explicit_map.values())) != len(explicit_map):
            raise ValueError(f"Non-injective shift map for § {para} nr.{nr}: {explicit_map}")
        if construct in ("STK_SHIFT_RANGE_DASH", "STK_SHIFT_RANGE_TIL", "STK_SHIFT_IMPLICIT"):
            if not (
                sh["old_start"] <= sh["old_end"]
                and sh["new_start"] <= sh["new_end"]
                and (sh["old_end"] - sh["old_start"]) == (sh["new_end"] - sh["new_start"])
            ):
                raise ValueError(f"Malformed range shift for § {para} nr.{nr}: {sh}")
        self.touched_structural_paras.add(para)

        # Ensure pre-bill domain covers the shift source stks (handles post-LBK drift cleanly)
        for old_s in sorted(explicit_map.keys()):
            if self._current_post_to_pre(para, old_s) is None and (para, old_s) not in self.inserted:
                self._ensure_pre_addr(para, old_s)

        ev = ShiftEvent(
            nr=nr,
            para=para,
            construct=construct,
            old_start=sh["old_start"],
            old_end=sh["old_end"],
            new_start=sh["new_start"],
            new_end=sh["new_end"],
            delta=sh["delta"],
            explicit_map=explicit_map,
            raw=sh["raw"],
        )
        self.shift_events.append(ev)

        # Compute simultaneous re-mapping on surviving pre-bill addresses (atomic shift!)
        updates: list[tuple[PreMapping, int]] = []
        for pm in self.pre_map.values():
            if pm.domain in (AddrDomain.UNCHANGED, AddrDomain.SHIFTED) and pm.post is not None:
                cur_p, cur_s = pm.post
                if cur_p == para and cur_s in explicit_map:
                    updates.append((pm, explicit_map[cur_s]))

        for pm, new_s in updates:
            pm.post = (para, new_s)
            pm.domain = AddrDomain.SHIFTED if new_s != pm.pre[1] else AddrDomain.UNCHANGED
            pm.delta = new_s - pm.pre[1]
            pm.explicit_target = new_s
            pm.shift_events.append(ev)

        # Also shift any previously inserted stks of `para` in the same bill if hit
        ins_updates: dict[Addr, InsertedAddr] = {}
        to_remove: list[Addr] = []
        for addr, iinfo in list(self.inserted.items()):
            if addr[0] == para and addr[1] in explicit_map:
                new_addr = (para, explicit_map[addr[1]])
                to_remove.append(addr)
                ins_updates[new_addr] = InsertedAddr(
                    post=new_addr,
                    inserted_by_nr=iinfo.inserted_by_nr,
                    construct=iinfo.construct,
                )
        for old_a in to_remove:
            del self.inserted[old_a]
        self.inserted.update(ins_updates)

        # Record corresponding Lean op
        if construct == "STK_SHIFT_LIST_OG":
            pairs = sh.get("explicit_pairs") or sorted(explicit_map.items())
            self.lean_ops.append(LeanOpRecord(
                kind="stkShiftList",
                nr=nr,
                params={"para": para, "pairs": [[int(o), int(n)] for o, n in pairs]},
                raw=sh["raw"],
            ))
        elif construct == "STK_SHIFT_PAIR_OG":
            oa, ob = sh["old_pair"]
            na, nb = sh["new_pair"]
            self.lean_ops.append(LeanOpRecord(
                kind="stkShiftPair",
                nr=nr,
                params={"para": para, "oldA": oa, "oldB": ob, "newA": na, "newB": nb},
                raw=sh["raw"],
            ))
        elif construct == "STK_SHIFT_SINGLE":
            self.lean_ops.append(LeanOpRecord(
                kind="stkShiftSingle",
                nr=nr,
                params={"para": para, "oldStk": sh["old_start"], "newStk": sh["new_start"]},
                raw=sh["raw"],
            ))
        else:
            self.lean_ops.append(LeanOpRecord(
                kind="stkShiftRange",
                nr=nr,
                params={
                    "para": para,
                    "oldStart": sh["old_start"],
                    "oldEnd": sh["old_end"],
                    "newStart": sh["new_start"],
                    "newEnd": sh["new_end"],
                },
                raw=sh["raw"],
            ))

    def _apply_stk_repeal(
        self,
        nr: int,
        para: str,
        target_pre_stks: list[int],
        becomes_by_pre: dict[int, int] | None = None,
        raw: str = "",
    ) -> None:
        """
        Repeal stks of `para`. Resolves pre-bill stk through any earlier shift
        (e.g. L 106 § 3 nr. 7: '§ 193, stk. 14, der bliver stk. 12, ophæves.').
        """
        self.touched_structural_paras.add(para)
        self.modified_paras.add(para)
        current_stks_for_lean: list[int] = []
        bbp = becomes_by_pre or {}

        for pre_s in target_pre_stks:
            self.repealed_stks_pre[para].add(pre_s)
            becomes_stk = bbp.get(pre_s)
            pm = self.pre_map.get((para, pre_s))
            if pm is not None and pm.domain in (AddrDomain.UNCHANGED, AddrDomain.SHIFTED) and pm.post is not None:
                cur_s = pm.post[1]
                if becomes_stk is not None:
                    self._record_der_bliver_check(nr, para, pre_s, becomes_stk, cur_s, raw)
                current_stks_for_lean.append(cur_s)
                pm.domain = AddrDomain.REPEALED
                pm.post = None
                pm.repealed_by_nr = nr
            else:
                # If not in pre_map (e.g. post-LBK stk), still record repeal of becomes_stk or pre_s
                cur_s = becomes_stk if becomes_stk is not None else pre_s
                if (para, cur_s) in self.inserted:
                    del self.inserted[(para, cur_s)]
                    current_stks_for_lean.append(cur_s)
                else:
                    self._ensure_pre_addr(para, pre_s)
                    pm2 = self.pre_map[(para, pre_s)]
                    current_stks_for_lean.append(cur_s)
                    pm2.domain = AddrDomain.REPEALED
                    pm2.post = None
                    pm2.repealed_by_nr = nr

        if current_stks_for_lean:
            self.lean_ops.append(LeanOpRecord(
                kind="stkRepeal",
                nr=nr,
                params={"para": para, "stks": sorted(set(current_stks_for_lean))},
                raw=raw,
            ))

    def _apply_stk_insert(self, nr: int, para: str, new_stks: list[int], raw: str = "") -> None:
        """Insert newly created stks at their exact post-shift positions."""
        if not new_stks:
            return
        self.touched_structural_paras.add(para)
        self.modified_paras.add(para)
        valid_new: list[int] = []
        for ns in new_stks:
            if ns <= 0:
                continue
            self.inserted[(para, ns)] = InsertedAddr(
                post=(para, ns),
                inserted_by_nr=nr,
                construct="INSERT_STK",
            )
            self.created_stk_before_nr[para].setdefault(ns, nr)
            valid_new.append(ns)
        if valid_new:
            self.lean_ops.append(LeanOpRecord(
                kind="stkInsert",
                nr=nr,
                params={"para": para, "newStks": sorted(set(valid_new))},
                raw=raw,
            ))

    def _apply_para_repeal(self, nr: int, paras: list[str], raw: str = "") -> None:
        """Pure paragraph repeal: marks every address of `paras` as REPEALED."""
        if not paras:
            return
        for pk in paras:
            self.touched_structural_paras.add(pk)
            self.repealed_paras.add(pk)
            self.whole_para_replaced_or_repealed.add(pk)
            for addr, pm in self.pre_map.items():
                if addr[0] == pk and pm.domain in (AddrDomain.UNCHANGED, AddrDomain.SHIFTED):
                    pm.domain = AddrDomain.REPEALED
                    pm.post = None
                    pm.repealed_by_nr = nr
            for addr in [a for a in self.inserted if a[0] == pk]:
                del self.inserted[addr]
        self.lean_ops.append(LeanOpRecord(
            kind="paraRepeal",
            nr=nr,
            params={"paras": list(paras)},
            raw=raw,
        ))

    def _apply_para_repeal_and_insert(
        self,
        nr: int,
        repealed_paras: list[str],
        inserted_paras: dict[str, dict[str, Any]],
        raw: str = "",
    ) -> None:
        """
        Combined repeal-and-insert construct:
          '§§ 15 a og 15 b ophæves og i stedet indsættes: § 15 a ... § 15 h'
        Old versions of `repealed_paras` are repealed; ALL `inserted_paras` are inserted.
        Only paragraphs in `repealed_paras - inserted_paras` are net-repealed!
        """
        ins_keys = set(inserted_paras.keys())
        for pk in repealed_paras:
            self.touched_structural_paras.add(pk)
            self.whole_para_replaced_or_repealed.add(pk)
            if pk in ins_keys:
                self.modified_paras.add(pk)
                self.repealed_paras.discard(pk)
            else:
                self.repealed_paras.add(pk)
            for addr, pm in self.pre_map.items():
                if addr[0] == pk and pm.domain in (AddrDomain.UNCHANGED, AddrDomain.SHIFTED):
                    pm.domain = AddrDomain.REPEALED
                    pm.post = None
                    pm.repealed_by_nr = nr
            for addr in [a for a in self.inserted if a[0] == pk]:
                del self.inserted[addr]

        inserted_addrs_lean: list[tuple[str, int]] = []
        for pk, pinfo in inserted_paras.items():
            self.touched_structural_paras.add(pk)
            self.repealed_paras.discard(pk)
            max_s = max(int(pinfo.get("maxStk", 1)), 1)
            # If an inserted para had old active placeholder addresses not listed in repealed_paras, clear them first
            for addr, pm in self.pre_map.items():
                if addr[0] == pk and pm.domain in (AddrDomain.UNCHANGED, AddrDomain.SHIFTED):
                    pm.domain = AddrDomain.REPEALED
                    pm.post = None
                    pm.repealed_by_nr = nr
            for s in range(1, max_s + 1):
                self.inserted[(pk, s)] = InsertedAddr(
                    post=(pk, s),
                    inserted_by_nr=nr,
                    construct="PARA_REPEAL_AND_INSERT",
                )
                inserted_addrs_lean.append((pk, s))
            if pk not in self.base_paras or self.base_paras[pk]["status"] != "active":
                self.inserted_paras.add(pk)
                self.created_before_nr.setdefault(pk, nr)

        all_rep = sorted(set(repealed_paras) | {
            pk for pk in ins_keys if pk in self.base_paras and self.base_paras[pk]["status"] == "active"
        })
        self.lean_ops.append(LeanOpRecord(
            kind="paraRepealAndInsert",
            nr=nr,
            params={"repealedParas": all_rep, "insertedAddrs": inserted_addrs_lean},
            raw=raw,
        ))

    def _apply_para_insert(
        self,
        nr: int,
        inserted_paras: dict[str, dict[str, Any]],
        raw: str = "",
    ) -> None:
        """Insert new paragraph(s) (e.g. 'Efter § X indsættes:' or new chapter)."""
        if not inserted_paras:
            return
        inserted_addrs_lean: list[tuple[str, int]] = []
        placeholder_rep: list[str] = []
        for pk, pinfo in inserted_paras.items():
            self.touched_structural_paras.add(pk)
            self.inserted_paras.add(pk)
            self.repealed_paras.discard(pk)
            self.created_before_nr.setdefault(pk, nr)
            max_s = max(int(pinfo.get("maxStk", 1)), 1)
            # Handle unused/reserved placeholder paragraph (e.g. Søloven §§ 503-504 (Ubenyttede))
            had_active = False
            for addr, pm in self.pre_map.items():
                if addr[0] == pk and pm.domain in (AddrDomain.UNCHANGED, AddrDomain.SHIFTED):
                    pm.domain = AddrDomain.REPEALED
                    pm.post = None
                    pm.repealed_by_nr = nr
                    had_active = True
            if had_active:
                placeholder_rep.append(pk)
            for s in range(1, max_s + 1):
                self.inserted[(pk, s)] = InsertedAddr(
                    post=(pk, s),
                    inserted_by_nr=nr,
                    construct="PARA_INSERT",
                )
                inserted_addrs_lean.append((pk, s))

        if placeholder_rep:
            self.lean_ops.append(LeanOpRecord(
                kind="paraRepealAndInsert",
                nr=nr,
                params={"repealedParas": sorted(set(placeholder_rep)), "insertedAddrs": inserted_addrs_lean},
                raw=raw,
            ))
        else:
            self.lean_ops.append(LeanOpRecord(
                kind="paraInsert",
                nr=nr,
                params={"insertedAddrs": inserted_addrs_lean},
                raw=raw,
            ))

    def _apply_para_replace(
        self,
        nr: int,
        target_paras: list[str],
        inserted_paras: dict[str, dict[str, Any]],
        raw: str = "",
    ) -> None:
        """Whole-paragraph replacement ('§ X affattes således:')."""
        merged_ins = dict(inserted_paras)
        for pk in target_paras:
            if pk not in merged_ins:
                merged_ins[pk] = {"maxStk": 1}
        self._apply_para_repeal_and_insert(nr, target_paras, merged_ins, raw=raw)

    def apply_amendment(self, am: dict[str, Any]) -> None:
        """Apply a single parsed `<AendringsNummer>` amendment to this `AddressMap`."""
        nr = int(am["nr"])
        defn = am.get("definition", "")
        full_text = am.get("full_text", "")
        parsed = am["parsed"]
        op = parsed["op"]
        targets = parsed.get("targets", [])

        # Parse Stk.-renumbering shift with our full 4-construct grammar
        sh = parse_stk_shift_clause(defn) or parse_stk_shift_clause(full_text)
        if sh is None and parsed.get("stk_shift"):
            ps = parsed["stk_shift"]
            sh = parse_stk_shift_clause(ps.get("raw", "")) or {
                "construct": ps.get("construct") or ("STK_SHIFT_RANGE_DASH" if ps["old_end"] != ps["old_start"] else "STK_SHIFT_SINGLE"),
                "old_start": ps["old_start"],
                "old_end": ps["old_end"],
                "new_start": ps["new_start"],
                "new_end": ps["new_end"],
                "explicit_map": ps.get("explicit_map") or {s: ps["new_start"] + (s - ps["old_start"]) for s in range(ps["old_start"], ps["old_end"] + 1)},
                "old_pair": ps.get("old_pair"),
                "new_pair": ps.get("new_pair"),
                "delta": ps["delta"],
                "raw": ps["raw"],
            }

        # Extract all "der bliver (til) stk. ..." continuation pairs (single, pair, list, or with nr./pkt. qualifiers)
        der_bliver_pairs = parse_der_bliver_pairs(defn)
        becomes_by_pre: dict[int, int] = dict(der_bliver_pairs)
        cont_becomes: int | None = der_bliver_pairs[0][1] if len(der_bliver_pairs) == 1 else None

        if op in ("INSERT_PARA", "INSERT_CHAPTER_OR_PARAS"):
            self._apply_para_insert(nr, parsed.get("inserted_paras", {}), raw=defn)

        elif op == "REPLACE_PARA":
            t_paras = [t["para"] for t in targets]
            self._apply_para_replace(nr, t_paras, parsed.get("inserted_paras", {}), raw=defn)

        elif op == "REPLACE_PARAS":
            t_paras = [t["para"] for t in targets]
            self._apply_para_repeal_and_insert(nr, t_paras, parsed.get("inserted_paras", {}), raw=defn)

        elif op == "REPEAL_PARA":
            t_paras = [t["para"] for t in targets]
            self._apply_para_repeal(nr, t_paras, raw=defn)

        elif op == "INSERT_STK":
            for t in targets:
                pk = t["para"]
                new_stks = list(parsed.get("new_stks", []))
                after_stk = int(parsed.get("after_stk", 0) or 0)
                becomes_stk = parsed.get("becomes_stk") or becomes_by_pre.get(after_stk) or cont_becomes

                # Consistency check if "Efter § X, stk. Y, der bliver stk. Z, indsættes..."
                if becomes_stk is not None and after_stk > 0:
                    pm = self.pre_map.get((pk, after_stk))
                    if pm and pm.post is not None:
                        self._record_der_bliver_check(nr, pk, after_stk, becomes_stk, pm.post[1], defn)

                if sh is not None:
                    # 1. Shift surviving stks out of the way first
                    self._apply_shift_clause(nr, pk, sh)
                    # 2. Insert new stks into the freed slots
                    if not new_stks:
                        delta = max(sh["delta"], 1)
                        new_stks = list(range(sh["old_start"], sh["old_start"] + delta))
                    self._apply_stk_insert(nr, pk, new_stks, raw=defn)
                else:
                    # Check whether this is an implicit middle-of-paragraph insertion without Rykningsklausul
                    cur_max = self.current_max_stk(pk)
                    if (
                        becomes_stk is None
                        and after_stk > 0
                        and after_stk < cur_max
                        and not any(ev.para == pk and ev.delta < 0 for ev in self.shift_events)
                    ):
                        delta = max(len(new_stks), 1)
                        old_lo = after_stk + 1
                        old_hi = cur_max
                        impl_sh = {
                            "construct": "STK_SHIFT_IMPLICIT",
                            "old_start": old_lo,
                            "old_end": old_hi,
                            "new_start": old_lo + delta,
                            "new_end": old_hi + delta,
                            "explicit_map": {s: s + delta for s in range(old_lo, old_hi + 1)},
                            "delta": delta,
                            "raw": f"Implicit shift: +{delta} stk inserted after stk. {after_stk}",
                        }
                        self._apply_shift_clause(nr, pk, impl_sh)
                    self._apply_stk_insert(nr, pk, new_stks, raw=defn)

        elif op == "REPEAL_STK":
            by_para: dict[str, list[int]] = defaultdict(list)
            for t in targets:
                addr = (t["para"], int(t["stk"]))
                by_para[t["para"]].append(int(t["stk"]))
                self.amended_para_stks.add(addr)
                self.amendments_by_addr[addr].append({"nr": nr, "op": op, "definition": defn})
            for pk, stks in by_para.items():
                # 1. Repeal target stks FIRST
                self._apply_stk_repeal(nr, pk, stks, becomes_by_pre=becomes_by_pre, raw=defn)
                # 2. Then shift remaining surviving stks into freed slots
                if sh is not None:
                    self._apply_shift_clause(nr, pk, sh)

        elif op == "REPLACE_STK":
            by_para_r: dict[str, list[int]] = defaultdict(list)
            for t in targets:
                pk = t["para"]
                st = int(t["stk"])
                self.modified_paras.add(pk)
                by_para_r[pk].append(st)
                self.amended_para_stks.add((pk, st))
                self.amendments_by_addr[(pk, st)].append({"nr": nr, "op": op, "definition": defn})
                b_stk = becomes_by_pre.get(st)
                if b_stk is not None and st > 0:
                    pm = self.pre_map.get((pk, st))
                    if pm and pm.post is not None:
                        self._record_der_bliver_check(nr, pk, st, b_stk, pm.post[1], defn)
            if sh is not None:
                for pk, stks in by_para_r.items():
                    self._apply_stk_repeal(nr, pk, stks, becomes_by_pre=becomes_by_pre, raw=defn)
                    self._apply_shift_clause(nr, pk, sh)
                    new_stks = list(parsed.get("new_stks", []))
                    if new_stks:
                        self._apply_stk_insert(nr, pk, new_stks, raw=defn)

        elif op in ("AMEND_IN_PLACE", "REPEAL_SUB"):
            d_l = defn.lower()
            is_multi_place = any(kw in d_l for kw in ("overalt", "flere steder", "to steder", "tre steder"))
            primary_para = targets[0]["para"] if targets else None
            for t in targets:
                pk = t["para"]
                st = int(t["stk"])
                self.modified_paras.add(pk)
                if t.get("role") not in ("insert_stk_anchor", "anchor"):
                    if st > 0:
                        self.amended_para_stks.add((pk, st))
                        self.amendments_by_addr[(pk, st)].append({"nr": nr, "op": op, "definition": defn})
                    else:
                        self.amended_para_stks.add((pk, 0))
                        self.amended_para_stks.add((pk, 1))
                        self.amendments_by_addr[(pk, 0)].append({"nr": nr, "op": op, "definition": defn})
                        self.amendments_by_addr[(pk, 1)].append({"nr": nr, "op": op, "definition": defn})
                        if is_multi_place:
                            self.amended_para_all_stks.add(pk)
                # Consistency check on "I § X, stk. Y [og W], [nr./pkt. ...,] der bliver stk. Z [og U]"
                b_stk = becomes_by_pre.get(st) if pk == primary_para else None
                if b_stk is None and len(targets) == 1:
                    b_stk = t.get("becomes_stk")
                if b_stk is not None and st > 0:
                    pm = self.pre_map.get((pk, st))
                    if pm and pm.post is not None:
                        self._record_der_bliver_check(nr, pk, st, b_stk, pm.post[1], defn)
                if sh is not None:
                    self._apply_shift_clause(nr, pk, sh)

    def apply_amendments(self, amendments: list[dict[str, Any]]) -> "AddressMap":
        for am in amendments:
            self.apply_amendment(am)
        return self

    # ------------------------------------------------------------------
    # Total Query API
    # ------------------------------------------------------------------

    def current_max_stk(self, para: str) -> int:
        max_s = 0
        for pm in self.pre_map.values():
            if pm.domain in (AddrDomain.UNCHANGED, AddrDomain.SHIFTED) and pm.post is not None:
                if pm.post[0] == para and pm.post[1] > max_s:
                    max_s = pm.post[1]
        for (p, s) in self.inserted:
            if p == para and s > max_s:
                max_s = s
        return max_s

    def resolve_pre(self, para: str, stk: int) -> PreMapping | None:
        return self.pre_map.get((para, stk))

    def resolve_post(self, para: str, stk: int) -> AddrDomain | None:
        """Total map on post-bill `(para, stk)` addresses."""
        if (para, stk) in self.inserted:
            return AddrDomain.INSERTED
        for pm in self.pre_map.values():
            if pm.domain in (AddrDomain.UNCHANGED, AddrDomain.SHIFTED) and pm.post == (para, stk):
                return pm.domain
        # Check if repealed
        if (para, stk) in self.pre_map and self.pre_map[(para, stk)].domain == AddrDomain.REPEALED:
            return AddrDomain.REPEALED
        return None

    def post_exists_stk(self, para: str, stk: int) -> bool:
        d = self.resolve_post(para, stk)
        return d in (AddrDomain.UNCHANGED, AddrDomain.SHIFTED, AddrDomain.INSERTED)

    def post_exists_para(self, para: str) -> bool:
        if para in self.repealed_paras:
            return False
        if self.current_max_stk(para) > 0:
            return True
        return para in self.base_paras and self.base_paras[para]["status"] == "active"

    def post_paras_table(self) -> dict[str, dict[str, Any]]:
        """
        Derive the exact post-bill paragraph table directly from `AddressMap`.
        Guarantees every paragraph's `status`, `maxStk`, and `repealedStks`
        are 100% consistent with the formal address bijection.
        """
        active_stks_by_para: dict[str, set[int]] = defaultdict(set)
        for pm in self.pre_map.values():
            if pm.domain in (AddrDomain.UNCHANGED, AddrDomain.SHIFTED) and pm.post is not None:
                active_stks_by_para[pm.post[0]].add(pm.post[1])
        for (pk, s) in self.inserted:
            active_stks_by_para[pk].add(s)

        all_paras = set(self.base_paras.keys()) | set(active_stks_by_para.keys()) | self.repealed_paras | self.inserted_paras
        table: dict[str, dict[str, Any]] = {}
        for pk in all_paras:
            stks = active_stks_by_para.get(pk, set())
            if pk in self.repealed_paras or (not stks and pk in self.base_paras and self.base_paras[pk]["status"] == "repealed"):
                table[pk] = {"status": "repealed", "maxStk": 0, "repealedStks": []}
            elif stks:
                max_s = max(stks)
                missing = sorted(set(range(1, max_s + 1)) - stks)
                table[pk] = {"status": "active", "maxStk": max_s, "repealedStks": missing}
            elif pk in self.base_paras:
                table[pk] = dict(self.base_paras[pk])
            else:
                table[pk] = {"status": "repealed", "maxStk": 0, "repealedStks": []}
        return table

    def find_noop_replacements_on_addr(
        self, src_para: str, src_stk: int, citing_stk_text: str | None
    ) -> list[dict[str, Any]]:
        """
        Inspect all amendments targeting `(src_para, src_stk)`. If EVERY amendment touching
        this address is a pure `AMEND_IN_PLACE` with explicit `ændres »OLD« til: »NEW«`
        clauses (no `indsættes`/`udgår`/`affattes`/`ophæves`) and NONE of the `»OLD«`
        substrings occurs in `citing_stk_text`, return the silent no-op amendment records.
        Otherwise return `[]`.
        """
        if not citing_stk_text:
            return []
        norm_stk = re.sub(r"\s+", " ", citing_stk_text).strip()
        ams = (
            self.amendments_by_addr.get((src_para, src_stk), [])
            if src_stk > 0
            else (
                self.amendments_by_addr.get((src_para, 0), [])
                + self.amendments_by_addr.get((src_para, 1), [])
            )
        )
        if not ams:
            return []
        noops: list[dict[str, Any]] = []
        for am in ams:
            if am["op"] != "AMEND_IN_PLACE":
                return []
            defn = am["definition"]
            d_low = defn.lower()
            # If the amendment also inserts/deletes text without »old« til: »new«, treat as active edit
            if any(kw in d_low for kw in ("indsættes", "udgår", "affattes", "ophæves")):
                return []
            repls = list(re.finditer(r"ændres\s+»([^«]+)«\s+til\s*:\s*»([^«]*)«", defn, re.I))
            if not repls:
                return []
            missing_olds: list[str] = []
            matched_any = False
            for m in repls:
                old_str = re.sub(r"\s+", " ", m.group(1)).strip()
                if old_str and old_str in norm_stk:
                    matched_any = True
                elif old_str:
                    missing_olds.append(old_str)
            if matched_any:
                return []
            noops.append({
                "nr": am["nr"],
                "definition": defn,
                "missing_old_texts": missing_olds,
            })
        return noops

    def is_citing_addr_suppressed(
        self, src_para: str, src_stk: int, citing_stk_text: str | None = None
    ) -> bool:
        """
        Strict per-(para, stk) suppression rule for shift-closure alerts.
        Suppresses ONLY if the citing paragraph was replaced/repealed as a whole,
        edited across all stks ('overalt'/'flere steder'), or this EXACT (para, stk)
        was effectively amended in the bill. NEVER over-suppresses unamended sibling stks,
        and when `citing_stk_text` is provided, refuses to suppress silent no-op
        `ændres »OLD« til: »NEW«` amendments whose `OLD` text does not exist in the target stk.
        """
        if src_para in self.whole_para_replaced_or_repealed:
            return True
        if src_para in self.amended_para_all_stks:
            return True
        amended = (
            (src_para, src_stk) in self.amended_para_stks
            if src_stk > 0
            else ((src_para, 0) in self.amended_para_stks or (src_para, 1) in self.amended_para_stks)
        )
        if not amended:
            return False
        if citing_stk_text and self.find_noop_replacements_on_addr(src_para, src_stk, citing_stk_text):
            return False
        return True

    def to_change_log(self) -> dict[str, Any]:
        """Compatibility view for downstream blast-radius and intra-statute checks."""
        return {
            "inserted_paras": set(self.inserted_paras),
            "repealed_paras": set(self.repealed_paras),
            "modified_paras": set(self.modified_paras),
            "repealed_stks": {k: set(v) for k, v in self.repealed_stks_pre.items()},
            "stk_shifts": [
                {
                    "para": ev.para,
                    "nr": ev.nr,
                    "construct": ev.construct,
                    "old_start": ev.old_start,
                    "old_end": ev.old_end,
                    "new_start": ev.new_start,
                    "new_end": ev.new_end,
                    "delta": ev.delta,
                    "explicit_map": dict(ev.explicit_map),
                    "raw": ev.raw,
                }
                for ev in self.shift_events
            ],
            "created_before_nr": dict(self.created_before_nr),
            "created_stk_before_nr": {k: dict(v) for k, v in self.created_stk_before_nr.items()},
        }

    # ------------------------------------------------------------------
    # Formal Bijection & Invariant Verification (mirrors Lean 4 Core)
    # ------------------------------------------------------------------

    def verify_invariants(self, scope_paras: set[str] | None = None) -> dict[str, Any]:
        """
        Verify formal AddressMap bijection invariants:
          1. Surviving injectivity: map restricted to surviving pre-bill addresses is injective.
          2. Inserted disjointness: inserted post-bill addresses are disjoint from surviving image.
          3. Post-bill address space uniqueness: no duplicate post-bill (para, stk) addresses.
          4. Continuation consistency: all 'der bliver stk. Z' clauses agree with AddressMap.
        """
        surviving_pre: list[Addr] = []
        surviving_image: list[Addr] = []
        for addr, pm in sorted(self.pre_map.items(), key=lambda kv: (encode_para_id(kv[0][0]), kv[0][1])):
            if scope_paras is not None and addr[0] not in scope_paras:
                continue
            if pm.domain in (AddrDomain.UNCHANGED, AddrDomain.SHIFTED) and pm.post is not None:
                surviving_pre.append(addr)
                surviving_image.append(pm.post)

        inserted_addrs = sorted(
            [a for a in self.inserted if scope_paras is None or a[0] in scope_paras],
            key=lambda a: (encode_para_id(a[0]), a[1]),
        )

        all_stks_positive = (
            all(a[1] >= 1 for a in surviving_pre)
            and all(a[1] >= 1 for a in surviving_image)
            and all(a[1] >= 1 for a in inserted_addrs)
        )
        surviving_injective = len(surviving_image) == len(set(surviving_image))
        overlap = set(surviving_image) & set(inserted_addrs)
        inserted_disjoint = len(overlap) == 0
        post_valid = all_stks_positive and surviving_injective and inserted_disjoint
        cont_mismatches = [c for c in self.der_bliver_checks if not c["match"]]

        distinct_clauses = {(c["nr"], c["para"]) for c in self.der_bliver_checks}
        return {
            "surviving_count": len(surviving_pre),
            "inserted_count": len(inserted_addrs),
            "all_stks_positive": all_stks_positive,
            "surviving_injective": surviving_injective,
            "inserted_disjoint": inserted_disjoint,
            "post_address_space_valid": post_valid,
            "overlap_collisions": sorted(overlap),
            "der_bliver_clauses_checked": len(distinct_clauses),
            "der_bliver_checked": len(self.der_bliver_checks),
            "der_bliver_mismatches": cont_mismatches,
            "all_invariants_hold": post_valid and len(cont_mismatches) == 0,
        }
