import DkLaw.Basic

namespace DkLaw.D.B19871400405
open DkLaw

def law : Law :=
  ⟨"B19871400405", "/eli/retsinfo/1987/14004", "BEKH",
   "Bekendtgørelse om Horsens Nørrestrand vildtreservat", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19871400405
