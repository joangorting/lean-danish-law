import DkLaw.Basic

namespace DkLaw.D.B20210174405
open DkLaw

def law : Law :=
  ⟨"B20210174405", "/eli/lta/2021/1744", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om bemyndigelse af justitsministeren til at fastsætte regler om drive in-arrangementer på Kulturministeriets område i forbindelse med håndtering af covid-", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210174405
