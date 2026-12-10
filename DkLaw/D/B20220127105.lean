import DkLaw.Basic

namespace DkLaw.D.B20220127105
open DkLaw

def law : Law :=
  ⟨"B20220127105", "/eli/lta/2022/1271", "BEKH",
   "Bekendtgørelse om retslægelig obduktion i forbindelse med dødsfald kort efter modtagelse af vaccination imod Coronavirussygdom 2019 (covid-19)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220127105
