import DkLaw.Basic

namespace DkLaw.D.B20050072605
open DkLaw

def law : Law :=
  ⟨"B20050072605", "/eli/lta/2005/726", "BEKH",
   "Bekendtgørelse for Grønland om Ankenævnet for Søfartsforhold (Forretningsorden)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050072605
