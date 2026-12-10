import DkLaw.Basic

namespace DkLaw.D.B20210254505
open DkLaw

def law : Law :=
  ⟨"B20210254505", "/eli/lta/2021/2545", "BEKH",
   "Bekendtgørelse om undtagelse af udgifter til kompensation for moms og energiafgifter til DR og regionale TV2 virksomheder fra delloftet for driftsudgifter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210254505
