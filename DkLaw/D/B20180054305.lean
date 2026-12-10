import DkLaw.Basic

namespace DkLaw.D.B20180054305
open DkLaw

def law : Law :=
  ⟨"B20180054305", "/eli/lta/2018/543", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om bemyndigelse af laboratorier til at udføre måleteknisk kontrol", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180054305
