import DkLaw.Basic

namespace DkLaw.D.B19870013405
open DkLaw

def law : Law :=
  ⟨"B19870013405", "/eli/lta/1987/134", "BEKH",
   "Bekendtgørelse om det grønlandske våben", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870013405
