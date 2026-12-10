import DkLaw.Basic

namespace DkLaw.D.B19910062305
open DkLaw

def law : Law :=
  ⟨"B19910062305", "/eli/lta/1991/623", "BEKH",
   "Bekendtgørelse om autorisation af et ritual for konfirmation Efter indstilling fra Kirkeministeriet har det den 19. juni 1991 behaget Hendes Majestæt Dronningen at autorisere nedenstående ritual for k", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910062305
