import DkLaw.Basic

namespace DkLaw.D.B19871709805
open DkLaw

def law : Law :=
  ⟨"B19871709805", "/eli/retsinfo/1987/17098", "BEKH",
   "Bestemmelser om lysanlæg for natbeflyvning af offentlige VMC- og private flyvepladser", "BL 3-21, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19871709805
