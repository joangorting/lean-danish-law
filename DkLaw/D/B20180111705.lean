import DkLaw.Basic

namespace DkLaw.D.B20180111705
open DkLaw

def law : Law :=
  ⟨"B20180111705", "/eli/lta/2018/1117", "BEKH",
   "Bekendtgørelse om undtagelse af udgifter til tilbagebetalingsordning vedrørende nye ejendomsvurderinger fra delloftet for driftsudgifter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180111705
