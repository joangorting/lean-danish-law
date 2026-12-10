import DkLaw.Basic

namespace DkLaw.D.B20240149105
open DkLaw

def law : Law :=
  ⟨"B20240149105", "/eli/lta/2024/1491", "BEKH",
   "Bekendtgørelse om filialer af tredjelandsforsikringsselskaber", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)))) "23" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 4, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "9", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 6", "16", 0⟩, ⟨"§ 6", "13", 0⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 16", "14", 2⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 21", "17", 0⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 23, stk. 2", "18", 0⟩, ⟨"§ 23, stk. 2", "21", 0⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 24, stk. 1", "2", 0⟩, ⟨"§ 25", "22", 0⟩, ⟨"§ 25", "24", 0⟩, ⟨"§ 26, stk. 1", "2", 2⟩, ⟨"§ 26, stk. 1", "10", 1⟩, ⟨"§ 26, stk. 1", "14", 2⟩, ⟨"§ 26, stk. 1", "16", 0⟩, ⟨"§ 26, stk. 1", "23", 3⟩, ⟨"§ 26, stk. 1", "24", 3⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 27, stk. 1", "2", 0⟩, ⟨"§ 27, stk. 1", "25", 0⟩, ⟨"§ 28, stk. 1", "14", 0⟩, ⟨"§ 28, stk. 1", "28", 2⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 28, stk. 3", "28", 1⟩, ⟨"§ 28, stk. 4", "28", 1⟩, ⟨"§ 30, stk. 1", "2", 1⟩, ⟨"§ 30, stk. 1", "4", 2⟩, ⟨"§ 30, stk. 1", "11", 0⟩, ⟨"§ 30, stk. 1", "13", 0⟩, ⟨"§ 30, stk. 1", "14", 0⟩, ⟨"§ 30, stk. 1", "16", 0⟩, ⟨"§ 30, stk. 1", "17", 1⟩, ⟨"§ 30, stk. 1", "17", 2⟩, ⟨"§ 30, stk. 1", "18", 1⟩, ⟨"§ 30, stk. 1", "18", 2⟩, ⟨"§ 30, stk. 1", "19", 0⟩, ⟨"§ 30, stk. 1", "20", 0⟩, ⟨"§ 30, stk. 1", "22", 1⟩, ⟨"§ 30, stk. 1", "22", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240149105
