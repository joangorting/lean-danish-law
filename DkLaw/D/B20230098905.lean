import DkLaw.Basic

namespace DkLaw.D.B20230098905
open DkLaw

def law : Law :=
  ⟨"B20230098905", "/eli/lta/2023/989", "BEKH",
   "Bekendtgørelse om konditionalitet for 2023", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 7, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "18", 0⟩, ⟨"§ 8, stk. 1", "8", 4⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 9", "8", 2⟩, ⟨"§ 9", "8", 3⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "23", 0⟩, ⟨"§ 13, stk. 1", "24", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 14, stk. 1", "13", 1⟩, ⟨"§ 14, stk. 3", "13", 1⟩, ⟨"§ 14, stk. 3", "12", 0⟩, ⟨"§ 14, stk. 3", "13", 0⟩, ⟨"§ 14, stk. 4", "13", 1⟩, ⟨"§ 15, stk. 1", "13", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "13", 1⟩, ⟨"§ 15, stk. 4", "13", 1⟩, ⟨"§ 16", "13", 1⟩, ⟨"§ 19, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 21, stk. 4", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13, stk. 1", "§ 23", "missing_para"⟩, ⟨"§ 13, stk. 1", "§ 24", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230098905
