import DkLaw.Basic

namespace DkLaw.D.B20250101005
open DkLaw

def law : Law :=
  ⟨"B20250101005", "/eli/lta/2025/1010", "BEKH",
   "Bekendtgørelse om konkurrenceudsættelse af støtteordning til grønne flybrændstoffer (SAF) i indenrigsluftfarten", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 5, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 5, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "15", 3⟩, ⟨"§ 7, stk. 2", "17", 2⟩, ⟨"§ 9, stk. 1", "17", 2⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 9, stk. 1", "138", 0⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 11, stk. 2", "9", 1⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 12, stk. 4", "9", 1⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 2", "13", 2⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 2", "12", 3⟩, ⟨"§ 16, stk. 1", "9", 1⟩, ⟨"§ 16, stk. 2", "15", 3⟩, ⟨"§ 16, stk. 2", "9", 1⟩, ⟨"§ 17, stk. 2", "9", 1⟩, ⟨"§ 17, stk. 3", "9", 1⟩, ⟨"§ 18, stk. 2", "9", 1⟩, ⟨"§ 18, stk. 3", "23", 3⟩, ⟨"§ 18, stk. 5", "2", 3⟩, ⟨"§ 19, stk. 1", "15", 1⟩, ⟨"§ 19, stk. 1", "15", 2⟩, ⟨"§ 19, stk. 1", "9", 0⟩, ⟨"§ 19, stk. 1", "17", 0⟩, ⟨"§ 19, stk. 2", "17", 4⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 20, stk. 2", "20", 2⟩, ⟨"§ 21, stk. 1", "9", 1⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 23, stk. 3", "2", 0⟩, ⟨"§ 23, stk. 3", "18", 3⟩, ⟨"§ 23, stk. 3", "18", 4⟩, ⟨"§ 23, stk. 3", "23", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9, stk. 1", "§ 138", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250101005
