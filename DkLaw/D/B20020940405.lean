import DkLaw.Basic

namespace DkLaw.D.B20020940405
open DkLaw

def law : Law :=
  ⟨"B20020940405", "/eli/retsinfo/2002/9404", "BEKH",
   "Bestemmelser om ikke-erhvervsmæssig svæveflyvning (BL 9-9, 2. udgave)", "BL 9-9, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020940405
