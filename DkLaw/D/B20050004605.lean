import DkLaw.Basic

namespace DkLaw.D.B20050004605
open DkLaw

def law : Law :=
  ⟨"B20050004605", "/eli/lta/2005/46", "BEKH",
   "Bekendtgørelse for Grønland om sædvanlige kundeoplysninger i finansielle virksomheder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050004605
