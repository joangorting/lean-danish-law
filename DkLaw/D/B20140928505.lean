import DkLaw.Basic

namespace DkLaw.D.B20140928505
open DkLaw

def law : Law :=
  ⟨"B20140928505", "/eli/retsinfo/2014/9285", "BEKH",
   "Bestemmelser om ændring af BL 3-10, Bestemmelser om luftfartshindringer, 2. udgave af 22. januar 2010 (BL 3-10 A) Udgave 1, 21. marts 2013", "BL 3-10, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140928505
