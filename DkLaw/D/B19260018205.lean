import DkLaw.Basic

namespace DkLaw.D.B19260018205
open DkLaw

def law : Law :=
  ⟨"B19260018205", "/eli/lta/1926/182", "BEKH",
   "Bekendtgørelse om Danmarks Ratifikation af den paa den anden almindelige Samfærdsels- og Transitkonference i Geneve den 9. December 1923 vedtagne Konvention og Statut angaaende mellemfolkelige Regler ", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19260018205
