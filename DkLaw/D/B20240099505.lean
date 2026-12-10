import DkLaw.Basic

namespace DkLaw.D.B20240099505
open DkLaw

def law : Law :=
  ⟨"B20240099505", "/eli/lta/2024/995", "BEKH",
   "Bekendtgørelse om støj fra vindmøller", "Vindmøllestøjbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 9, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "5 u", 1⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 5", "4", 2⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 3", "4", 1⟩, ⟨"§ 7, stk. 3", "4", 2⟩, ⟨"§ 8, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 2", "4", 2⟩, ⟨"§ 8, stk. 3", "6", 0⟩, ⟨"§ 8, stk. 3", "4", 0⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 9, stk. 1", "8", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 4", "4", 1⟩, ⟨"§ 9, stk. 4", "4", 2⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 2", "9", 2⟩, ⟨"§ 10, stk. 2", "8", 3⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 2", "6", 1⟩, ⟨"§ 12, stk. 3", "5", 0⟩, ⟨"§ 12, stk. 3", "6", 0⟩, ⟨"§ 13, stk. 1", "12", 1⟩, ⟨"§ 13, stk. 1", "12", 2⟩, ⟨"§ 13, stk. 2", "12", 3⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 1", "9", 2⟩, ⟨"§ 14, stk. 1", "9", 3⟩, ⟨"§ 14, stk. 1", "9", 4⟩, ⟨"§ 14, stk. 1", "10", 1⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 2", "8", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 3", "§ 5 u", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240099505
