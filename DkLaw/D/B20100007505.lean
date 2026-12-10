import DkLaw.Basic

namespace DkLaw.D.B20100007505
open DkLaw

def law : Law :=
  ⟨"B20100007505", "/eli/lta/2010/75", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kvalitetsstandard for botilbud efter § 108 i serviceloven", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100007505
