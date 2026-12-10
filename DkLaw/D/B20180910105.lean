import DkLaw.Basic

namespace DkLaw.D.B20180910105
open DkLaw

def law : Law :=
  ⟨"B20180910105", "/eli/retsinfo/2018/9101", "BEKH",
   "BL 5-44 Bestemmelser om ophævelse af bestemmelser om sikkerhed og sundhed for besætningsmedlemmer under tjeneste på luftfartøj (4. udgave af 27. februar 2018)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180910105
