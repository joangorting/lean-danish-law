import DkLaw.Basic

namespace DkLaw.D.B19801722505
open DkLaw

def law : Law :=
  ⟨"B19801722505", "/eli/retsinfo/1980/17225", "BEKH",
   "Bestemmelser om amatørbygning af luftfartøjer", "BL 1-5, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19801722505
