import DkLaw.Basic

namespace DkLaw.D.B19920015105
open DkLaw

def law : Law :=
  ⟨"B19920015105", "/eli/lta/1992/151", "BEKH",
   "Bekendtgørelse om skattefritagelse for visse godtgørelsesbeløb for stormskader m.v. den 25. og 26. januar og 26.-28. februar 1990", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920015105
