import DkLaw.Basic

namespace DkLaw.D.B20230049505
open DkLaw

def law : Law :=
  ⟨"B20230049505", "/eli/lta/2023/495", "BEKH",
   "Bekendtgørelse om fastsættelse af virkningstidspunktet for opkrævningslovens § 4, stk. 1, 3. pkt., og § 5 som affattet ved henholdsvis § 2, nr. 2 og 3, i lov om ændring af kildeskatteloven, opkrævning", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230049505
