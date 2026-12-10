import DkLaw.Basic

namespace DkLaw.D.B20020028205
open DkLaw

def law : Law :=
  ⟨"B20020028205", "/eli/lta/2002/282", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser på fødevare- og veterinærområdet under Ministeriet for Fødevarer, Landbrug og Fiskeri", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020028205
