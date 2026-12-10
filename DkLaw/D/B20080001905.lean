import DkLaw.Basic

namespace DkLaw.D.B20080001905
open DkLaw

def law : Law :=
  ⟨"B20080001905", "/eli/lta/2008/19", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod samling og udførsel af kaniner samt om forbud mod vaccination mod myxomatose", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080001905
