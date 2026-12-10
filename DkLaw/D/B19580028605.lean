import DkLaw.Basic

namespace DkLaw.D.B19580028605
open DkLaw

def law : Law :=
  ⟨"B19580028605", "/eli/lta/1958/286", "BEKH",
   "Bekendtgørelse om anerkendelse af den norske menighed ved Kong Haakon kirken i København.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19580028605
