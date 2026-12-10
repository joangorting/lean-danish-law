import DkLaw.Basic

namespace DkLaw.D.B20210052105
open DkLaw

def law : Law :=
  ⟨"B20210052105", "/eli/lta/2021/521", "BEKH",
   "Bekendtgørelse om fredning af visse dyre- og plantearter og pleje af tilskadekommet vildt", "Artsfredningsbekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 3, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 3, []⟩ .leaf))) "35" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 2, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 9, stk. 1", "5", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 9, stk. 3", "7", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 1⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 3⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 19", "14", 1⟩, ⟨"§ 19", "14", 2⟩, ⟨"§ 19", "14", 3⟩, ⟨"§ 19", "14", 4⟩, ⟨"§ 19", "15", 0⟩, ⟨"§ 21", "9", 1⟩, ⟨"§ 21", "12", 0⟩, ⟨"§ 22", "5", 1⟩, ⟨"§ 22", "11", 1⟩, ⟨"§ 22", "15", 1⟩, ⟨"§ 23, stk. 1", "5", 1⟩, ⟨"§ 23, stk. 1", "11", 1⟩, ⟨"§ 23, stk. 1", "15", 1⟩, ⟨"§ 23, stk. 2", "9", 0⟩, ⟨"§ 23, stk. 2", "12", 0⟩, ⟨"§ 23, stk. 2", "19", 0⟩, ⟨"§ 24, stk. 1", "5", 1⟩, ⟨"§ 24, stk. 1", "11", 1⟩, ⟨"§ 24, stk. 1", "15", 1⟩, ⟨"§ 24, stk. 1", "15", 2⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 26, stk. 1", "25", 0⟩, ⟨"§ 27, stk. 1", "25", 0⟩, ⟨"§ 27, stk. 2", "25", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 31", "30", 1⟩, ⟨"§ 34, stk. 1", "4", 1⟩, ⟨"§ 34, stk. 1", "5", 1⟩, ⟨"§ 34, stk. 1", "6", 0⟩, ⟨"§ 34, stk. 1", "7", 1⟩, ⟨"§ 34, stk. 1", "7", 2⟩, ⟨"§ 34, stk. 1", "10", 0⟩, ⟨"§ 34, stk. 1", "11", 1⟩, ⟨"§ 34, stk. 1", "14", 0⟩, ⟨"§ 34, stk. 1", "15", 0⟩, ⟨"§ 34, stk. 1", "26", 0⟩, ⟨"§ 34, stk. 1", "27", 0⟩, ⟨"§ 34, stk. 1", "29", 1⟩, ⟨"§ 34, stk. 1", "29", 2⟩, ⟨"§ 34, stk. 1", "29", 3⟩, ⟨"§ 34, stk. 1", "7", 0⟩, ⟨"§ 34, stk. 1", "20", 0⟩, ⟨"§ 34, stk. 1", "28", 0⟩, ⟨"§ 34, stk. 3", "1", 1⟩, ⟨"§ 34, stk. 3", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210052105
