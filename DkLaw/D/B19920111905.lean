import DkLaw.Basic

namespace DkLaw.D.B19920111905
open DkLaw

def law : Law :=
  ⟨"B19920111905", "/eli/lta/1992/1119", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indførsel af kartofler (undtagen læggekartofler) og ethanol", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920111905
