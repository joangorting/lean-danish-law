import DkLaw.Basic

namespace DkLaw.D.B20140976905
open DkLaw

def law : Law :=
  ⟨"B20140976905", "/eli/retsinfo/2014/9769", "BEKH",
   "Bestemmelser om udøvelse af lufttrafiktjeneste, BL 7-6 Udgave 7, 3. oktober 2014", "BL 7-6",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140976905
