import DkLaw.Basic

namespace DkLaw.D.B20030054605
open DkLaw

def law : Law :=
  ⟨"B20030054605", "/eli/lta/2003/546", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om præmieringsordning for offentlige arbejdsgivere, der fastansætter personer fra støttet arbejde i ordinært arbejde og bekendtgørelse om præmieringsordni", "",
   (.node .leaf "1" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030054605
