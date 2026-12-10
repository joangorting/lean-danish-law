import DkLaw.Basic

namespace DkLaw.D.B20060961105
open DkLaw

def law : Law :=
  ⟨"B20060961105", "/eli/retsinfo/2006/9611", "BEKH",
   "Bestemmelser om ophævelse af BL 5-31, 4. udgave af 19. maj 1993, Bestemmelser om periodisk flyvetræning i luftfartsforetagender, der udfører erhvervsmæssig transport af passagerer, post og/eller fragt", "BL 5-31, 5. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060961105
