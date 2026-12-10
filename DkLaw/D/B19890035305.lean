import DkLaw.Basic

namespace DkLaw.D.B19890035305
open DkLaw

def law : Law :=
  ⟨"B19890035305", "/eli/lta/1989/353", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om helbredskontrol med personer beskæftiget ved fjerkræslagterier og -konservesfabrikker og om ophævelse af bekendtgørelse om helbredskontrol med personer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890035305
