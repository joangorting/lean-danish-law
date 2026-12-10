import DkLaw.Basic

namespace DkLaw.D.A19460036829
open DkLaw

def law : Law :=
  ⟨"A19460036829", "/eli/lta/1946/368", "LBKH",
   "Bekendtgørelse af Lov om Tillæg til Borgerlig Straffelov angaaende Forræderi og anden landsskadelig Virksomhed. (* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19460036829
