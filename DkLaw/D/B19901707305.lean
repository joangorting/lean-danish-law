import DkLaw.Basic

namespace DkLaw.D.B19901707305
open DkLaw

def law : Law :=
  ⟨"B19901707305", "/eli/retsinfo/1990/17073", "BEKH",
   "Bestemmelser om balloncertifikat, varmluftsballon", "BL 6-19, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19901707305
