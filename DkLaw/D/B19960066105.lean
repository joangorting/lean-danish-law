import DkLaw.Basic

namespace DkLaw.D.B19960066105
open DkLaw

def law : Law :=
  ⟨"B19960066105", "/eli/lta/1996/661", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ændring af bekendtgørelse om tilslutning af vindkraftanlæg til elnettet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960066105
