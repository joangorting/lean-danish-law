import DkLaw.Basic

namespace DkLaw.D.B20240151805
open DkLaw

def law : Law :=
  ⟨"B20240151805", "/eli/lta/2024/1518", "BEKH",
   "Bekendtgørelse om betaling af medlems- og efterlønsbidrag til en a-kasse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "10" ⟨"active", 6, []⟩ (.node .leaf "11" ⟨"active", 8, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 7, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)) "26" ⟨"active", 3, []⟩ (.node (.node .leaf "27" ⟨"active", 8, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 6, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 9, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 7", "8", 0⟩, ⟨"§ 2, stk. 2", "3", 1⟩, ⟨"§ 2, stk. 2", "4", 1⟩, ⟨"§ 2, stk. 2", "14", 0⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 4", "13", 0⟩, ⟨"§ 3, stk. 4", "14", 0⟩, ⟨"§ 4, stk. 2", "5", 2⟩, ⟨"§ 4, stk. 4", "5", 2⟩, ⟨"§ 4, stk. 4", "9", 4⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "13", 1⟩, ⟨"§ 5, stk. 2", "4", 5⟩, ⟨"§ 6, stk. 5", "8", 0⟩, ⟨"§ 6, stk. 5", "26", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 8, stk. 9", "8", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 9, stk. 6", "4", 1⟩, ⟨"§ 9, stk. 6", "14", 1⟩, ⟨"§ 9, stk. 6", "4", 5⟩, ⟨"§ 11, stk. 1", "10", 3⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 6", "12", 1⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 14, stk. 1", "13", 3⟩, ⟨"§ 14, stk. 2", "3", 2⟩, ⟨"§ 14, stk. 2", "4", 3⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 17, stk. 1", "4", 1⟩, ⟨"§ 18", "4", 1⟩, ⟨"§ 18", "3", 1⟩, ⟨"§ 18", "14", 1⟩, ⟨"§ 19, stk. 1", "4", 1⟩, ⟨"§ 20", "4", 1⟩, ⟨"§ 23, stk. 1", "16", 0⟩, ⟨"§ 23, stk. 1", "22", 0⟩, ⟨"§ 23, stk. 2", "21", 0⟩, ⟨"§ 23, stk. 2", "22", 0⟩, ⟨"§ 24, stk. 1", "16", 0⟩, ⟨"§ 24, stk. 1", "22", 0⟩, ⟨"§ 25, stk. 2", "24", 0⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 2⟩, ⟨"§ 27, stk. 1", "3", 0⟩, ⟨"§ 27, stk. 1", "16", 0⟩, ⟨"§ 27, stk. 1", "20", 0⟩, ⟨"§ 27, stk. 1", "23", 0⟩, ⟨"§ 27, stk. 3", "3", 1⟩, ⟨"§ 27, stk. 3", "3", 3⟩, ⟨"§ 27, stk. 3", "16", 0⟩, ⟨"§ 27, stk. 3", "20", 0⟩, ⟨"§ 27, stk. 3", "23", 0⟩, ⟨"§ 27, stk. 4", "4", 0⟩, ⟨"§ 27, stk. 4", "16", 4⟩, ⟨"§ 27, stk. 7", "2", 0⟩, ⟨"§ 27, stk. 7", "26", 0⟩, ⟨"§ 28, stk. 3", "8", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240151805
