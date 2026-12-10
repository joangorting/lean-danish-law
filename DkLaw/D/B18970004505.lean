import DkLaw.Basic

namespace DkLaw.D.B18970004505
open DkLaw

def law : Law :=
  ⟨"B18970004505", "/eli/lta/1897/45", "BEKH",
   "Bekendtgørelse angaaende allerhøjeste Autorisation af en revideret Liturgi for Brudevielse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18970004505
