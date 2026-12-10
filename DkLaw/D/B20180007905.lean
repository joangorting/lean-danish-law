import DkLaw.Basic

namespace DkLaw.D.B20180007905
open DkLaw

def law : Law :=
  ⟨"B20180007905", "/eli/lta/2018/79", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ibrugtagning af domstolenes sagsportal i borgerlige retssager og sager om optagelse af bevis om borgerlige krav", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180007905
