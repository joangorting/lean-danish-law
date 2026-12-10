import DkLaw.Basic

namespace DkLaw.D.B20030944905
open DkLaw

def law : Law :=
  ⟨"B20030944905", "/eli/retsinfo/2003/9449", "BEKH",
   "Bestemmelser om flyvepladsreglement for Københavns Lufthavn, Kastrup", "BL 11-1, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030944905
