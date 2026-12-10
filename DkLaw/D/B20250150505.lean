import DkLaw.Basic

namespace DkLaw.D.B20250150505
open DkLaw

def law : Law :=
  ⟨"B20250150505", "/eli/lta/2025/1505", "BEKH",
   "Bekendtgørelse om køretøjer i forsøg med dobbelttrailer-vogntog", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 9, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 3, []⟩ (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "5", 0⟩, ⟨"§ 4", "7", 0⟩, ⟨"§ 6", "22", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 6", "23", 2⟩, ⟨"§ 15, stk. 1", "26", 3⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24", "7", 2⟩, ⟨"§ 24", "7", 3⟩, ⟨"§ 24", "8", 1⟩, ⟨"§ 25, stk. 1", "4", 0⟩, ⟨"§ 25, stk. 1", "7", 0⟩, ⟨"§ 25, stk. 1", "8", 1⟩, ⟨"§ 25, stk. 1", "8", 2⟩, ⟨"§ 25, stk. 1", "8", 3⟩, ⟨"§ 25, stk. 1", "8", 4⟩, ⟨"§ 25, stk. 1", "9", 1⟩, ⟨"§ 25, stk. 1", "9", 2⟩, ⟨"§ 25, stk. 1", "10", 0⟩, ⟨"§ 25, stk. 1", "21", 0⟩, ⟨"§ 25, stk. 1", "22", 3⟩, ⟨"§ 25, stk. 1", "22", 6⟩, ⟨"§ 25, stk. 1", "22", 7⟩, ⟨"§ 25, stk. 1", "22", 8⟩, ⟨"§ 25, stk. 1", "24", 0⟩, ⟨"§ 25, stk. 1", "1", 2⟩, ⟨"§ 25, stk. 2", "8", 1⟩, ⟨"§ 25, stk. 2", "8", 2⟩, ⟨"§ 25, stk. 2", "8", 3⟩, ⟨"§ 25, stk. 2", "8", 4⟩, ⟨"§ 25, stk. 2", "22", 7⟩, ⟨"§ 25, stk. 2", "22", 8⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250150505
