import DkLaw.Basic

namespace DkLaw.D.B20020030605
open DkLaw

def law : Law :=
  ⟨"B20020030605", "/eli/lta/2002/306", "BEKH",
   "Bekendtgørelse om afgrænsningen af søterritoriet ved Færøerne", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020030605
