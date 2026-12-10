import DkLaw.Basic

namespace DkLaw.D.B20030078205
open DkLaw

def law : Law :=
  ⟨"B20030078205", "/eli/lta/2003/782", "BEKH",
   "Bekendtgørelse om ikrafttræden af lov om ændring af søloven (Gennemførelse af 1996-protokollen til Globalbegrænsningskonventionen af 1976)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030078205
