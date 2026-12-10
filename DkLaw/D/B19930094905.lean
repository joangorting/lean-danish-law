import DkLaw.Basic

namespace DkLaw.D.B19930094905
open DkLaw

def law : Law :=
  ⟨"B19930094905", "/eli/lta/1993/949", "BEKH",
   "Bekendtgørelse om undtagelse af skydevåben fra forbudet i våbenloven for Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930094905
