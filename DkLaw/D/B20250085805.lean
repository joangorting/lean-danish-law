import DkLaw.Basic

namespace DkLaw.D.B20250085805
open DkLaw

def law : Law :=
  ⟨"B20250085805", "/eli/lta/2025/858", "BEKH",
   "Bekendtgørelse om plejehjem og beskyttede boliger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 8, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 7, []⟩ .leaf)) "19" ⟨"active", 10, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 4, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 4, stk. 1", "8", 0⟩, ⟨"§ 4, stk. 2", "8", 0⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "5", 1⟩, ⟨"§ 7", "4", 1⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 1", "11", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 5⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 4⟩, ⟨"§ 11, stk. 6", "11", 3⟩, ⟨"§ 11, stk. 7", "11", 4⟩, ⟨"§ 11, stk. 8", "11", 1⟩, ⟨"§ 11, stk. 8", "11", 4⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "8", 3⟩, ⟨"§ 14, stk. 3", "9", 0⟩, ⟨"§ 14, stk. 3", "11", 0⟩, ⟨"§ 17", "18", 0⟩, ⟨"§ 17", "19", 0⟩, ⟨"§ 17", "18", 3⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 6", "18", 4⟩, ⟨"§ 18, stk. 7", "18", 4⟩, ⟨"§ 19, stk. 4", "19", 8⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 19, stk. 5", "19", 3⟩, ⟨"§ 19, stk. 6", "19", 3⟩, ⟨"§ 19, stk. 7", "19", 3⟩, ⟨"§ 19, stk. 7", "19", 4⟩, ⟨"§ 19, stk. 7", "19", 5⟩, ⟨"§ 19, stk. 7", "19", 6⟩, ⟨"§ 19, stk. 9", "19", 3⟩, ⟨"§ 19, stk. 9", "19", 4⟩, ⟨"§ 19, stk. 9", "19", 5⟩, ⟨"§ 19, stk. 9", "19", 6⟩, ⟨"§ 19, stk. 9", "19", 7⟩, ⟨"§ 19, stk. 9", "19", 8⟩, ⟨"§ 19, stk. 10", "19", 3⟩, ⟨"§ 19, stk. 10", "19", 4⟩, ⟨"§ 19, stk. 10", "19", 5⟩, ⟨"§ 19, stk. 10", "19", 6⟩, ⟨"§ 19, stk. 10", "19", 7⟩, ⟨"§ 19, stk. 10", "19", 8⟩, ⟨"§ 19, stk. 10", "19", 9⟩, ⟨"§ 20, stk. 3", "17", 3⟩, ⟨"§ 22, stk. 1", "18", 0⟩, ⟨"§ 22, stk. 1", "19", 0⟩, ⟨"§ 23", "19", 0⟩, ⟨"§ 26, stk. 2", "19", 1⟩, ⟨"§ 26, stk. 2", "19", 7⟩, ⟨"§ 26, stk. 2", "19", 10⟩, ⟨"§ 26, stk. 3", "22", 2⟩, ⟨"§ 26, stk. 4", "26", 2⟩, ⟨"§ 26, stk. 4", "26", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 20, stk. 3", "§ 17, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250085805
