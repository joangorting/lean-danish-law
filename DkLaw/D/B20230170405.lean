import DkLaw.Basic

namespace DkLaw.D.B20230170405
open DkLaw

def law : Law :=
  ⟨"B20230170405", "/eli/lta/2023/1704", "BEKH",
   "Bekendtgørelse om sygedagpenge til søfarende", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)))) "3" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 3, []⟩ .leaf) "32" ⟨"active", 2, []⟩ (.node (.node .leaf "33" ⟨"active", 3, []⟩ .leaf) "34" ⟨"active", 5, []⟩ .leaf)) "35" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "36" ⟨"active", 3, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 1, []⟩ (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf))) "40" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "41" ⟨"active", 3, []⟩ .leaf) "42" ⟨"active", 2, []⟩ .leaf) "43" ⟨"active", 1, []⟩ (.node (.node .leaf "44" ⟨"active", 1, []⟩ .leaf) "45" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 3", "2", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 5", "7", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14", "13", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 18, stk. 1", "3", 1⟩, ⟨"§ 18, stk. 2", "8", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 1", "3", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 20", "21", 1⟩, ⟨"§ 23, stk. 2", "24", 0⟩, ⟨"§ 26, stk. 1", "24", 0⟩, ⟨"§ 26, stk. 1", "27", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 27", "40", 0⟩, ⟨"§ 28, stk. 2", "29", 0⟩, ⟨"§ 28, stk. 2", "34", 3⟩, ⟨"§ 30, stk. 1", "31", 0⟩, ⟨"§ 32, stk. 1", "29", 0⟩, ⟨"§ 32, stk. 1", "33", 0⟩, ⟨"§ 32, stk. 2", "30", 0⟩, ⟨"§ 32, stk. 2", "32", 1⟩, ⟨"§ 33, stk. 3", "29", 0⟩, ⟨"§ 33, stk. 3", "33", 1⟩, ⟨"§ 33, stk. 3", "33", 2⟩, ⟨"§ 34, stk. 1", "15", 1⟩, ⟨"§ 34, stk. 3", "6", 0⟩, ⟨"§ 34, stk. 3", "15", 0⟩, ⟨"§ 36, stk. 3", "66", 0⟩, ⟨"§ 41, stk. 2", "9", 1⟩, ⟨"§ 44", "6", 0⟩, ⟨"§ 44", "15", 0⟩, ⟨"§ 44", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 36, stk. 3", "§ 66", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230170405
