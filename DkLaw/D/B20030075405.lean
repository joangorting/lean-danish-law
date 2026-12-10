import DkLaw.Basic

namespace DkLaw.D.B20030075405
open DkLaw

def law : Law :=
  ⟨"B20030075405", "/eli/lta/2003/754", "BEKH",
   "Bekendtgørelse om ikrafttræden for Grønland af bekendtgørelse om offshoredykkeroperationer og offshoredykkermateriel", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030075405
