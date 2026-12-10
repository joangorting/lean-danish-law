import DkLaw.Basic

namespace DkLaw.D.B20010095005
open DkLaw

def law : Law :=
  ⟨"B20010095005", "/eli/lta/2001/950", "BEKH",
   "Bekendtgørelse om ophævelse af dele af lov om støtte til jordbrugets strukturudvikling og til økologisk produktion inden for jordbrug og fiskeri m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010095005
