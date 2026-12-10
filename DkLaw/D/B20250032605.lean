import DkLaw.Basic

namespace DkLaw.D.B20250032605
open DkLaw

def law : Law :=
  ⟨"B20250032605", "/eli/lta/2025/326", "BEKH",
   "Bekendtgørelse om tilskud til minivådområder 2024 og 2025", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 7, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 8, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 7, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 3⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 3", "17", 0⟩, ⟨"§ 2, stk. 3", "2", 4⟩, ⟨"§ 2, stk. 3", "2", 5⟩, ⟨"§ 2, stk. 3", "2", 6⟩, ⟨"§ 2, stk. 3", "2", 7⟩, ⟨"§ 2, stk. 3", "2", 8⟩, ⟨"§ 2, stk. 7", "2", 4⟩, ⟨"§ 2, stk. 7", "2", 5⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "5", 3⟩, ⟨"§ 4, stk. 1", "17", 0⟩, ⟨"§ 4, stk. 2", "14", 0⟩, ⟨"§ 4, stk. 2", "17", 0⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 2", "1", 3⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "11", 1⟩, ⟨"§ 5, stk. 4", "10", 1⟩, ⟨"§ 5, stk. 5", "1", 3⟩, ⟨"§ 5, stk. 7", "5", 3⟩, ⟨"§ 7, stk. 2", "6", 1⟩, ⟨"§ 10, stk. 1", "5", 4⟩, ⟨"§ 10, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 1", "5", 4⟩, ⟨"§ 12", "4", 1⟩, ⟨"§ 12", "15", 0⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 5", "13", 2⟩, ⟨"§ 13, stk. 5", "13", 3⟩, ⟨"§ 14", "1", 3⟩, ⟨"§ 15, stk. 1", "15", 8⟩, ⟨"§ 15, stk. 2", "6", 0⟩, ⟨"§ 15, stk. 2", "7", 0⟩, ⟨"§ 15, stk. 2", "9", 0⟩, ⟨"§ 15, stk. 2", "11", 0⟩, ⟨"§ 15, stk. 4", "4", 0⟩, ⟨"§ 15, stk. 5", "15", 1⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 4", "2", 3⟩, ⟨"§ 16, stk. 4", "2", 4⟩, ⟨"§ 16, stk. 4", "2", 5⟩, ⟨"§ 16, stk. 4", "2", 6⟩, ⟨"§ 16, stk. 4", "2", 7⟩, ⟨"§ 16, stk. 4", "2", 8⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 16, stk. 5", "12", 0⟩, ⟨"§ 16, stk. 5", "17", 0⟩, ⟨"§ 16, stk. 5", "16", 4⟩, ⟨"§ 16, stk. 6", "16", 4⟩, ⟨"§ 16, stk. 6", "16", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 17, stk. 4", "13", 1⟩, ⟨"§ 17, stk. 4", "13", 2⟩, ⟨"§ 17, stk. 4", "13", 3⟩, ⟨"§ 17, stk. 7", "17", 6⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 1", "9", 0⟩, ⟨"§ 19, stk. 1", "10", 0⟩, ⟨"§ 19, stk. 1", "11", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21", "12", 0⟩, ⟨"§ 22", "13", 0⟩, ⟨"§ 23, stk. 1", "14", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 2", "5", 0⟩, ⟨"§ 24, stk. 2", "15", 0⟩, ⟨"§ 24, stk. 2", "16", 0⟩, ⟨"§ 24, stk. 2", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250032605
