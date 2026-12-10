import DkLaw.Basic

namespace DkLaw.D.B20140976805
open DkLaw

def law : Law :=
  ⟨"B20140976805", "/eli/retsinfo/2014/9768", "BEKH",
   "Bestemmelser om ubemandede friballoner, BL 7-9 Udgave 3, 3. oktober 2014", "BL 7-9",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140976805
