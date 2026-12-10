import DkLaw.Basic

namespace DkLaw.D.B20260100205
open DkLaw

def law : Law :=
  ⟨"B20260100205", "/eli/lta/2026/1002", "BEKH",
   "Bekendtgørelse om asbest i arbejdsmiljøet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 4, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 4, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)))) "3" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node (.node .leaf "33" ⟨"active", 3, []⟩ .leaf) "34" ⟨"active", 6, []⟩ .leaf)) "35" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 2, []⟩ (.node .leaf "39" ⟨"active", 6, []⟩ .leaf))) "4" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "40" ⟨"active", 2, []⟩ .leaf) "41" ⟨"active", 2, []⟩ .leaf) "42" ⟨"active", 1, []⟩ (.node (.node .leaf "43" ⟨"active", 3, []⟩ .leaf) "44" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 2", "37", 0⟩, ⟨"§ 9, stk. 2", "37", 0⟩, ⟨"§ 11, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 4", "11", 2⟩, ⟨"§ 20, stk. 2", "37", 0⟩, ⟨"§ 20, stk. 2", "34", 2⟩, ⟨"§ 20, stk. 2", "34", 3⟩, ⟨"§ 20, stk. 2", "34", 4⟩, ⟨"§ 20, stk. 2", "34", 1⟩, ⟨"§ 20, stk. 2", "34", 5⟩, ⟨"§ 20, stk. 2", "34", 6⟩, ⟨"§ 20, stk. 2", "35", 0⟩, ⟨"§ 20, stk. 2", "36", 0⟩, ⟨"§ 23, stk. 4", "30", 0⟩, ⟨"§ 23, stk. 4", "31", 0⟩, ⟨"§ 33, stk. 2", "9", 1⟩, ⟨"§ 33, stk. 3", "33", 1⟩, ⟨"§ 34, stk. 1", "7", 0⟩, ⟨"§ 34, stk. 4", "34", 3⟩, ⟨"§ 39, stk. 6", "39", 1⟩, ⟨"§ 40, stk. 2", "39", 1⟩, ⟨"§ 41, stk. 2", "18", 0⟩, ⟨"§ 43, stk. 1", "6", 1⟩, ⟨"§ 43, stk. 1", "7", 0⟩, ⟨"§ 43, stk. 1", "40", 0⟩, ⟨"§ 43, stk. 2", "6", 0⟩, ⟨"§ 43, stk. 2", "7", 0⟩, ⟨"§ 43, stk. 2", "31", 0⟩, ⟨"§ 43, stk. 2", "33", 0⟩, ⟨"§ 43, stk. 2", "40", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260100205
