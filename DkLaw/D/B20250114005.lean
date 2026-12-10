import DkLaw.Basic

namespace DkLaw.D.B20250114005
open DkLaw

def law : Law :=
  ⟨"B20250114005", "/eli/lta/2025/1140", "BEKH",
   "Bekendtgørelse om delegation af social- og boligministerens beføjelser om ansøgningspulje til bisidderordning for udsatte borgere med grønlandsk baggrund", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250114005
