import DkLaw.Basic

namespace DkLaw.D.B19800014405
open DkLaw

def law : Law :=
  ⟨"B19800014405", "/eli/lta/1980/144", "BEKH",
   "Bekendtgørelse af koncession for Københavns Frihavns- og Stevedoreselskab A/S til i Københavns Frihavn at udøve frihavnsvirksomhed", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19800014405
