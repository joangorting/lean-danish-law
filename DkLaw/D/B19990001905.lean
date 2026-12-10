import DkLaw.Basic

namespace DkLaw.D.B19990001905
open DkLaw

def law : Law :=
  ⟨"B19990001905", "/eli/lta/1999/19", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse angående benyttelse af og handel med mælkeflasker m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990001905
