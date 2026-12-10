import DkLaw.Basic

namespace DkLaw.D.B20250149505
open DkLaw

def law : Law :=
  ⟨"B20250149505", "/eli/lta/2025/1495", "BEKH",
   "Bekendtgørelse om dataindberetning i lettilgængeligt kommunalt behandlingstilbud til børn og unge i psykisk mistrivsel og symptomer på psykisk lidelse", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250149505
