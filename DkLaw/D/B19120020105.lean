import DkLaw.Basic

namespace DkLaw.D.B19120020105
open DkLaw

def law : Law :=
  ⟨"B19120020105", "/eli/lta/1912/201", "BEKH",
   "Bekendtgørelse angaaende Autorisation af nye Ritualer for Daab, Nadvere og Brudevielse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19120020105
