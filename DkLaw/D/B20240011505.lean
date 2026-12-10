import DkLaw.Basic

namespace DkLaw.D.B20240011505
open DkLaw

def law : Law :=
  ⟨"B20240011505", "/eli/lta/2024/115", "BEKH",
   "Bekendtgørelse om fravigelse af lov om ligebehandling af mænd og kvinder med hensyn til beskæftigelse m.v. for så vidt angår stillinger som præst, forkynder m.v. i trossamfund uden for folkekirken", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240011505
