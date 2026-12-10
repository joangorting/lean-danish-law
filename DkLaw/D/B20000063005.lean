import DkLaw.Basic

namespace DkLaw.D.B20000063005
open DkLaw

def law : Law :=
  ⟨"B20000063005", "/eli/lta/2000/630", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om undtagelse af visse kategorier af skibe fra reglerne i kapitel 5 i lov om beskyttelse af havmiljøet (kloakspildevand).", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000063005
