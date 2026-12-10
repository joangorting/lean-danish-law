import DkLaw.Basic

namespace DkLaw.D.B20060001505
open DkLaw

def law : Law :=
  ⟨"B20060001505", "/eli/lta/2006/15", "BEKH",
   "Bekendtgørelse af aftale af 10. august 2005 mellem Danmark og Færøerne om beskatning af indkomst for arbejde om bord på skibe i internationalt skibsregister", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060001505
