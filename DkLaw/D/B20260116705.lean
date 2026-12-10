import DkLaw.Basic

namespace DkLaw.D.B20260116705
open DkLaw

def law : Law :=
  ⟨"B20260116705", "/eli/lta/2026/1167", "BEKH",
   "Bekendtgørelse om detailforskrifter for køretøjers indretning, udstyr og anvendelse", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 5, []⟩ .leaf)) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)))) "25" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 5, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node .leaf "32" ⟨"active", 4, []⟩ .leaf))) "33" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 4", "6", 0⟩, ⟨"§ 4", "8", 0⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 4", "20", 3⟩, ⟨"§ 20, stk. 5", "20", 1⟩, ⟨"§ 20, stk. 5", "20", 2⟩, ⟨"§ 20, stk. 5", "20", 3⟩, ⟨"§ 20, stk. 5", "20", 4⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 24, stk. 2", "22", 1⟩, ⟨"§ 24, stk. 2", "22", 2⟩, ⟨"§ 24, stk. 2", "22", 4⟩, ⟨"§ 24, stk. 3", "22", 1⟩, ⟨"§ 24, stk. 3", "22", 2⟩, ⟨"§ 24, stk. 3", "22", 4⟩, ⟨"§ 26", "25", 0⟩, ⟨"§ 27, stk. 1", "25", 0⟩, ⟨"§ 27, stk. 4", "25", 0⟩, ⟨"§ 27, stk. 5", "25", 0⟩, ⟨"§ 31, stk. 1", "11", 3⟩, ⟨"§ 32, stk. 2", "32", 1⟩, ⟨"§ 32, stk. 3", "32", 1⟩, ⟨"§ 32, stk. 4", "32", 1⟩, ⟨"§ 33, stk. 2", "33", 1⟩, ⟨"§ 34, stk. 1", "3", 0⟩, ⟨"§ 34, stk. 1", "4", 0⟩, ⟨"§ 34, stk. 1", "6", 0⟩, ⟨"§ 34, stk. 1", "9", 0⟩, ⟨"§ 34, stk. 1", "11", 1⟩, ⟨"§ 34, stk. 1", "11", 2⟩, ⟨"§ 34, stk. 1", "11", 4⟩, ⟨"§ 34, stk. 1", "12", 0⟩, ⟨"§ 34, stk. 1", "13", 1⟩, ⟨"§ 34, stk. 1", "14", 0⟩, ⟨"§ 34, stk. 1", "17", 1⟩, ⟨"§ 34, stk. 1", "18", 0⟩, ⟨"§ 34, stk. 1", "19", 0⟩, ⟨"§ 34, stk. 1", "20", 1⟩, ⟨"§ 34, stk. 1", "20", 2⟩, ⟨"§ 34, stk. 1", "20", 3⟩, ⟨"§ 34, stk. 1", "20", 5⟩, ⟨"§ 34, stk. 1", "21", 0⟩, ⟨"§ 34, stk. 1", "27", 0⟩, ⟨"§ 34, stk. 1", "28", 1⟩, ⟨"§ 34, stk. 1", "29", 0⟩, ⟨"§ 34, stk. 2", "11", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260116705
