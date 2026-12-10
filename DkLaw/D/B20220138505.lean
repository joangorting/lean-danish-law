import DkLaw.Basic

namespace DkLaw.D.B20220138505
open DkLaw

def law : Law :=
  ⟨"B20220138505", "/eli/lta/2022/1385", "BEKH",
   "Bekendtgørelse om undtagelse af udgifter til håndtering af økonomiske konsekvenser af COVID-19 hos mink fra delloftet for driftsudgifter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220138505
