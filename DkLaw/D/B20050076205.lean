import DkLaw.Basic

namespace DkLaw.D.B20050076205
open DkLaw

def law : Law :=
  ⟨"B20050076205", "/eli/lta/2005/762", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til pilot- og demonstrationsprojekter om græsningsselskaber og naturplaner", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050076205
