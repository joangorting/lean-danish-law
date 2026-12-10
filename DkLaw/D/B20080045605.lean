import DkLaw.Basic

namespace DkLaw.D.B20080045605
open DkLaw

def law : Law :=
  ⟨"B20080045605", "/eli/lta/2008/456", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kvalitetsmæssige krav m.m. til kødprodukter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080045605
