import DkLaw.Basic

namespace DkLaw.D.B20210172505
open DkLaw

def law : Law :=
  ⟨"B20210172505", "/eli/lta/2021/1725", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om bemyndigelse af justitsministeren til at fastsætte regler om drive in-arrangementer på Kirkeministeriets område i forbindelse med håndtering af covid-1", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210172505
