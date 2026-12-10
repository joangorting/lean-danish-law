import DkLaw.Basic

namespace DkLaw.D.B20240094405
open DkLaw

def law : Law :=
  ⟨"B20240094405", "/eli/lta/2024/944", "BEKH",
   "Bekendtgørelse om konditionalitet for 2024", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 9, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 6, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "20", 0⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 6", "8", 2⟩, ⟨"§ 8, stk. 6", "8", 3⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10", "8", 1⟩, ⟨"§ 10", "8", 2⟩, ⟨"§ 10", "8", 3⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "25", 0⟩, ⟨"§ 14, stk. 1", "8", 4⟩, ⟨"§ 14, stk. 1", "8", 1⟩, ⟨"§ 14, stk. 1", "15", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 1", "14", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "14", 1⟩, ⟨"§ 16, stk. 4", "14", 1⟩, ⟨"§ 17", "14", 1⟩, ⟨"§ 17", "15", 0⟩, ⟨"§ 18, stk. 1", "14", 1⟩, ⟨"§ 18, stk. 3", "14", 1⟩, ⟨"§ 18, stk. 4", "14", 0⟩, ⟨"§ 18, stk. 4", "17", 0⟩, ⟨"§ 18, stk. 4", "14", 1⟩, ⟨"§ 21, stk. 1", "4", 0⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 21, stk. 2", "1", 1⟩, ⟨"§ 21, stk. 2", "1", 2⟩, ⟨"§ 21, stk. 2", "1", 3⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 21, stk. 5", "7", 0⟩, ⟨"§ 21, stk. 5", "12", 0⟩, ⟨"§ 23, stk. 4", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 14, stk. 1", "§ 25", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240094405
