import DkLaw.Basic

namespace DkLaw.D.B20260112705
open DkLaw

def law : Law :=
  ⟨"B20260112705", "/eli/lta/2026/1127", "BEKH",
   "Bekendtgørelse om etableringsstøtte til unge landbrugere 2027", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "10", 0⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 6, stk. 2", "10", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 3", "4", 1⟩, ⟨"§ 6, stk. 3", "5", 0⟩, ⟨"§ 7", "49", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 14, stk. 1", "4", 2⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 15", "4", 0⟩, ⟨"§ 15", "7", 0⟩, ⟨"§ 16, stk. 2", "14", 0⟩, ⟨"§ 16, stk. 2", "15", 0⟩, ⟨"§ 17, stk. 1", "10", 0⟩, ⟨"§ 17, stk. 2", "11", 1⟩, ⟨"§ 17, stk. 2", "11", 2⟩, ⟨"§ 17, stk. 2", "4", 1⟩, ⟨"§ 17, stk. 2", "14", 2⟩, ⟨"§ 17, stk. 2", "15", 0⟩, ⟨"§ 19, stk. 1", "14", 0⟩, ⟨"§ 19, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 2", "14", 2⟩, ⟨"§ 19, stk. 2", "15", 0⟩, ⟨"§ 19, stk. 2", "4", 1⟩, ⟨"§ 20, stk. 1", "17", 1⟩, ⟨"§ 20, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 2", "18", 0⟩, ⟨"§ 20, stk. 2", "19", 0⟩, ⟨"§ 20, stk. 3", "17", 1⟩, ⟨"§ 20, stk. 4", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7", "§ 49", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260112705
