import DkLaw.Basic

namespace DkLaw.D.B20240104805
open DkLaw

def law : Law :=
  ⟨"B20240104805", "/eli/lta/2024/1048", "BEKH",
   "Bekendtgørelse om fastsættelse af virkningstidspunket for § 18 a, stk. 3, i lov om inddrivelse af gæld til det offentlige som affattet ved § 1, nr. 25, i lov om ændring af lov om inddrivelse af gæld t", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240104805
