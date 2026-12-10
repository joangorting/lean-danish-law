import DkLaw.Basic

namespace DkLaw.D.B20061013305
open DkLaw

def law : Law :=
  ⟨"B20061013305", "/eli/retsinfo/2006/10133", "BEKH",
   "Bestemmelser om helikopterdæk på havanlæg", "BL 3-5, 4. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20061013305
