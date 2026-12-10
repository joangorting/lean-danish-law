import DkLaw.Basic

namespace DkLaw.D.B20260001805
open DkLaw

def law : Law :=
  ⟨"B20260001805", "/eli/lta/2026/18", "BEKH",
   "Bekendtgørelse om fravigelse af rådighedsforpligtelsen efter § 69 k, stk. 1 og 3, og § 75, stk. 1, i lov om aktiv socialpolitik", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260001805
