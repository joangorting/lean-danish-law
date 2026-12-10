import DkLaw.Basic

namespace DkLaw.D.B19851400405
open DkLaw

def law : Law :=
  ⟨"B19851400405", "/eli/retsinfo/1985/14004", "BEKH",
   "Bekendtgørelse om Vejle Inderfjord vildtreservat", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19851400405
