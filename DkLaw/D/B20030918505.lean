import DkLaw.Basic

namespace DkLaw.D.B20030918505
open DkLaw

def law : Law :=
  ⟨"B20030918505", "/eli/retsinfo/2003/9185", "BEKH",
   "Meddelelser fra Søfartsstyrelsen E. Fiskeskibes bygning og udstyr m.v. Kapitel E VI A, Beskyttelse af besætningen (arbejdsmiljø og sikkerhed m.v.), 1. januar 2003", "meddelelser e",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030918505
