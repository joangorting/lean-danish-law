import DkLaw.Basic

namespace DkLaw.D.B20220135905
open DkLaw

def law : Law :=
  ⟨"B20220135905", "/eli/lta/2022/1359", "BEKH",
   "Bekendtgørelse om anvendelse af bekendtgørelse for regnskab og revision for projekt- og aktivitetstilskud som grundlag for administration af visse Covid-19 ordninger på Kulturministeriets område", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220135905
