import DkLaw.Basic

namespace DkLaw.D.B20060080305
open DkLaw

def law : Law :=
  ⟨"B20060080305", "/eli/lta/2006/803", "BEKH",
   "Bekendtgørelse om de erhvervsgymnasiale uddannelser i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060080305
