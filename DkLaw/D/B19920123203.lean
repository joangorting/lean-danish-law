import DkLaw.Basic

namespace DkLaw.D.B19920123203
open DkLaw

def law : Law :=
  ⟨"B19920123203", "/eli/lta/1992/1232", "ANDH",
   "Anordning om ophævelse af anordning nr. 300 af 20. maj 1987 om medlemskab af folkekirken under midlertidigt ophold i udlandet.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920123203
