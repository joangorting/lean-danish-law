import DkLaw.Basic

namespace DkLaw.D.B19901705905
open DkLaw

def law : Law :=
  ⟨"B19901705905", "/eli/retsinfo/1990/17059", "BEKH",
   "Bestemmelser om flyvepladser på vandområder for søflyvemaskiner m.v.", "BL 3-36, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19901705905
