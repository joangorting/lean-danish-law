import DkLaw.Basic

namespace DkLaw.D.B19941775005
open DkLaw

def law : Law :=
  ⟨"B19941775005", "/eli/retsinfo/1994/17750", "BEKH",
   "Bestemmelser om overflyvningsafgifter (en-route afgifter), København FIR", "BL 9-7, 3. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19941775005
