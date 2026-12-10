import DkLaw.Basic

namespace DkLaw.D.B20140911305
open DkLaw

def law : Law :=
  ⟨"B20140911305", "/eli/retsinfo/2014/9113", "BEKH",
   "Bestemmelser for anvendelse af EU-forordning nr. 1107/2006 om handicappedes rettigheder på luftfartsområdet (BL 9-20) (Udgave 2, 16. december 2013)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140911305
