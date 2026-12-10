import DkLaw.Basic

namespace DkLaw.D.B20030900805
open DkLaw

def law : Law :=
  ⟨"B20030900805", "/eli/retsinfo/2003/9008", "BEKH",
   "Meddelelser fra Søfartsstyrelsen F. Mindre erhvervsfartøjers bygning og udstyr m.v. Kapitel F XI Særlige bestemmelser for Grønland 1. Februar 2003", "meddelelser f",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030900805
