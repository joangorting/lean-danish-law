import DkLaw.Basic

namespace DkLaw.D.B19881702505
open DkLaw

def law : Law :=
  ⟨"B19881702505", "/eli/retsinfo/1988/17025", "BEKH",
   "Bestemmelser om udlejning af luftfartøjer uden fører til privatflyvning", "BL 10-5, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19881702505
