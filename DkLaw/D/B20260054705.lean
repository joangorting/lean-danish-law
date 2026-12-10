import DkLaw.Basic

namespace DkLaw.D.B20260054705
open DkLaw

def law : Law :=
  ⟨"B20260054705", "/eli/lta/2026/547", "BEKH",
   "Bekendtgørelse om grænsen pr. fuldtidsperson for kommunernes udgifter til øvrig vejledning og opkvalificering m.v. samt til mentorstøtte i forhold til den kommunale budgetgaranti", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260054705
