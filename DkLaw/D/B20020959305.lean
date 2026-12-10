import DkLaw.Basic

namespace DkLaw.D.B20020959305
open DkLaw

def law : Law :=
  ⟨"B20020959305", "/eli/retsinfo/2002/9593", "BEKH",
   "Bestemmelser om bemanding og udstyr, rute-, charter- og taxaflyvning (BL 5-41, 3. udgave)", "BL 5-41, 3. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020959305
