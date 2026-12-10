import DkLaw.Basic

namespace DkLaw.D.B20180024005
open DkLaw

def law : Law :=
  ⟨"B20180024005", "/eli/lta/2018/240", "BEKH",
   "Bekendtgørelse om gasdistributionsselskaber", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 3, []⟩ .leaf) "32" ⟨"active", 4, []⟩ .leaf) "33" ⟨"active", 2, []⟩ (.node .leaf "34" ⟨"active", 1, []⟩ .leaf))) "35" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 2, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "9", 0⟩, ⟨"§ 4, stk. 1", "10", 0⟩, ⟨"§ 4, stk. 2", "25", 0⟩, ⟨"§ 4, stk. 2", "11", 0⟩, ⟨"§ 4, stk. 4", "19", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 5", "6", 1⟩, ⟨"§ 5", "6", 2⟩, ⟨"§ 5", "6", 3⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "11", 0⟩, ⟨"§ 7", "21", 0⟩, ⟨"§ 7", "24", 0⟩, ⟨"§ 8", "11", 0⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 9, stk. 1", "11", 0⟩, ⟨"§ 9, stk. 2", "4", 1⟩, ⟨"§ 9, stk. 2", "24", 0⟩, ⟨"§ 9, stk. 2", "22", 0⟩, ⟨"§ 10, stk. 1", "4", 1⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 1", "13", 0⟩, ⟨"§ 10, stk. 1", "31", 2⟩, ⟨"§ 10, stk. 2", "4", 1⟩, ⟨"§ 10, stk. 2", "20", 0⟩, ⟨"§ 10, stk. 2", "24", 0⟩, ⟨"§ 10, stk. 2", "31", 2⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 11", "12", 0⟩, ⟨"§ 19, stk. 1", "4", 2⟩, ⟨"§ 19, stk. 1", "24", 1⟩, ⟨"§ 19, stk. 1", "24", 2⟩, ⟨"§ 21, stk. 2", "17", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26, stk. 2", "12", 0⟩, ⟨"§ 32, stk. 3", "32", 2⟩, ⟨"§ 33, stk. 2", "33", 1⟩, ⟨"§ 34", "4", 1⟩, ⟨"§ 34", "12", 0⟩, ⟨"§ 34", "13", 0⟩, ⟨"§ 34", "17", 0⟩, ⟨"§ 34", "18", 1⟩, ⟨"§ 34", "21", 0⟩, ⟨"§ 34", "24", 0⟩, ⟨"§ 34", "25", 0⟩, ⟨"§ 34", "29", 0⟩, ⟨"§ 34", "31", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180024005
