import DkLaw.Basic

namespace DkLaw.D.B20091010305
open DkLaw

def law : Law :=
  ⟨"B20091010305", "/eli/retsinfo/2009/10103", "BEKH",
   "Bestemmelser om godkendelse af foreninger til konstruktion, fremstilling, ombygning, reparation, restaurering og vedligeholdelse af luftfartøjer på amatørbasis", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20091010305
