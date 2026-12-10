import DkLaw.Basic

namespace DkLaw.D.B20230145605
open DkLaw

def law : Law :=
  ⟨"B20230145605", "/eli/lta/2023/1456", "BEKH",
   "Bekendtgørelse om Lønmodtagernes Garantifond", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 6, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 2", "3", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 5", "6", 3⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 2", "2 a", 0⟩, ⟨"§ 7, stk. 2", "2 b", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "1", 0⟩, ⟨"§ 8, stk. 3", "6", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 20, stk. 1", "18", 1⟩, ⟨"§ 20, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 5", "20", 1⟩, ⟨"§ 21, stk. 1", "20", 1⟩, ⟨"§ 21, stk. 6", "7", 1⟩, ⟨"§ 21, stk. 6", "7", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 2", "§ 2 a", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 2 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230145605
