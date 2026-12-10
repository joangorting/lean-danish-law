import DkLaw.Basic

namespace DkLaw.D.B20230050505
open DkLaw

def law : Law :=
  ⟨"B20230050505", "/eli/lta/2023/505", "BEKH",
   "Bekendtgørelse om tilskud m.v. til institutioner for almengymnasiale uddannelser og almen voksenuddannelse m.v.", "AGV-tilskudsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "17", 0⟩, ⟨"§ 1", "30", 1⟩, ⟨"§ 1", "30", 2⟩, ⟨"§ 1", "30", 3⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 1", "5", 3⟩, ⟨"§ 7, stk. 1", "10", 1⟩, ⟨"§ 7, stk. 3", "9", 0⟩, ⟨"§ 7, stk. 3", "14", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 8", "7", 2⟩, ⟨"§ 8", "7", 3⟩, ⟨"§ 8", "7", 4⟩, ⟨"§ 9", "7", 3⟩, ⟨"§ 10, stk. 1", "7", 2⟩, ⟨"§ 11", "7", 2⟩, ⟨"§ 12, stk. 2", "7", 2⟩, ⟨"§ 13, stk. 1", "7", 2⟩, ⟨"§ 13, stk. 1", "23", 2⟩, ⟨"§ 13, stk. 2", "7", 2⟩, ⟨"§ 14", "7", 4⟩, ⟨"§ 14", "7", 3⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "10", 0⟩, ⟨"§ 16, stk. 3", "11", 0⟩, ⟨"§ 20, stk. 1", "20", 2⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 22, stk. 2", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 30", "missing_para"⟩, ⟨"§ 1", "§ 30", "missing_para"⟩, ⟨"§ 1", "§ 30", "missing_para"⟩, ⟨"§ 13, stk. 1", "§ 23, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230050505
