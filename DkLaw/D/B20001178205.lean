import DkLaw.Basic

namespace DkLaw.D.B20001178205
open DkLaw

def law : Law :=
  ⟨"B20001178205", "/eli/retsinfo/2000/11782", "BEKH",
   "Bestemmelser om flyvning i MNPS- og RVSM luftrum", "BL 5-55, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20001178205
