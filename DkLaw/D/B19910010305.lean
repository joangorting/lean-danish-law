import DkLaw.Basic

namespace DkLaw.D.B19910010305
open DkLaw

def law : Law :=
  ⟨"B19910010305", "/eli/lta/1991/103", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde (sager vedrørende erhvervsuddannelseslovens § 45)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910010305
