import DkLaw.Basic

namespace DkLaw.D.B20240094905
open DkLaw

def law : Law :=
  ⟨"B20240094905", "/eli/lta/2024/949", "BEKH",
   "Bekendtgørelse om tilsagnsforhøjelse i forbindelse med visse tilskud til vådområdeprojekter og lavbundsprojekter m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240094905
