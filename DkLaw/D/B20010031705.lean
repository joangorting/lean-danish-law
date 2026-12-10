import DkLaw.Basic

namespace DkLaw.D.B20010031705
open DkLaw

def law : Law :=
  ⟨"B20010031705", "/eli/lta/2001/317", "BEKH",
   "Bekendtgørelse om ophævelse af lov om tilskud til produktudvikling af jordbrugs- og fiskeriprodukter samt forsøgsfiskeri m.m. og dele af lov om støtte til jordbrugets strukturudvikling og til økologis", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010031705
