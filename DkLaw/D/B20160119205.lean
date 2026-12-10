import DkLaw.Basic

namespace DkLaw.D.B20160119205
open DkLaw

def law : Law :=
  ⟨"B20160119205", "/eli/lta/2016/1192", "BEKH",
   "Bekendtgørelse om anvendelse af § 30, stk. 1 og 2, i lov om ophavsret", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160119205
