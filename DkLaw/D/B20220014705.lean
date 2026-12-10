import DkLaw.Basic

namespace DkLaw.D.B20220014705
open DkLaw

def law : Law :=
  ⟨"B20220014705", "/eli/lta/2022/147", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser efter lov om arbejdsgiveres adgang til at pålægge lønmodtagere forevisning af coronapas, test for covid-19 m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220014705
