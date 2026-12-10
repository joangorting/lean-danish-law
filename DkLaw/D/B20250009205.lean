import DkLaw.Basic

namespace DkLaw.D.B20250009205
open DkLaw

def law : Law :=
  ⟨"B20250009205", "/eli/lta/2025/92", "BEKH",
   "Bekendtgørelse om hjælp til anskaffelse af hjælpemidler og forbrugsgoder efter lov om social service", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 6, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 4, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "3", 3⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 3⟩, ⟨"§ 19, stk. 3", "12", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 5", "20", 1⟩, ⟨"§ 20, stk. 6", "20", 1⟩, ⟨"§ 21", "20", 1⟩, ⟨"§ 22, stk. 1", "20", 2⟩, ⟨"§ 22, stk. 2", "20", 2⟩, ⟨"§ 22, stk. 3", "20", 2⟩, ⟨"§ 22, stk. 4", "20", 2⟩, ⟨"§ 23", "20", 3⟩, ⟨"§ 23", "20", 4⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 24, stk. 4", "6", 1⟩, ⟨"§ 25", "7", 2⟩, ⟨"§ 25", "11", 2⟩, ⟨"§ 25", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250009205
