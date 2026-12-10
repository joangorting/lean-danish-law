import DkLaw.Basic

namespace DkLaw.D.A20250056829
open DkLaw

def law : Law :=
  ⟨"A20250056829", "/eli/lta/2025/568", "LBKH",
   "Bekendtgørelse af lov om Aarhus Letbane", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "14 a" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf)) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "19" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf))) "20" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "14", 3⟩, ⟨"§ 4, stk. 3", "10", 3⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 2", "13", 0⟩, ⟨"§ 14 a, stk. 3", "1", 2⟩, ⟨"§ 14 a, stk. 3", "1", 3⟩, ⟨"§ 14 a, stk. 3", "14 a", 1⟩, ⟨"§ 14 a, stk. 3", "14 a", 2⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 16", "2", 0⟩, ⟨"§ 17, stk. 1", "2", 0⟩, ⟨"§ 17, stk. 1", "19", 0⟩, ⟨"§ 18, stk. 1", "2", 0⟩, ⟨"§ 18, stk. 1", "17", 2⟩, ⟨"§ 19, stk. 1", "17", 0⟩, ⟨"§ 19, stk. 6", "17", 0⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 2", "17", 0⟩, ⟨"§ 20, stk. 3", "17", 0⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 2⟩, ⟨"§ 20, stk. 4", "20", 3⟩, ⟨"§ 20, stk. 5", "20", 4⟩, ⟨"§ 21, stk. 1", "2", 0⟩, ⟨"§ 22, stk. 1", "2", 0⟩, ⟨"§ 22, stk. 2", "2", 0⟩, ⟨"§ 23", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250056829
