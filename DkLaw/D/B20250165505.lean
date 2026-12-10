import DkLaw.Basic

namespace DkLaw.D.B20250165505
open DkLaw

def law : Law :=
  ⟨"B20250165505", "/eli/lta/2025/1655", "BEKH",
   "Bekendtgørelse om udførelse af syn af erhvervskøretøjer ved vejsiden", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "19" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 6, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 3, stk. 1", "10", 0⟩, ⟨"§ 3, stk. 1", "13", 0⟩, ⟨"§ 3, stk. 2", "8", 0⟩, ⟨"§ 3, stk. 2", "10", 0⟩, ⟨"§ 3, stk. 2", "13", 0⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 1", "19", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "1", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "7", 2⟩, ⟨"§ 8, stk. 3", "15", 0⟩, ⟨"§ 8, stk. 4", "10", 0⟩, ⟨"§ 8, stk. 4", "13", 0⟩, ⟨"§ 8, stk. 4", "17", 0⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 4", "17", 0⟩, ⟨"§ 16, stk. 1", "8", 0⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 1", "8", 0⟩, ⟨"§ 17, stk. 1", "10", 0⟩, ⟨"§ 17, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 3", "8", 0⟩, ⟨"§ 18, stk. 3", "10", 0⟩, ⟨"§ 18, stk. 3", "13", 0⟩, ⟨"§ 19, stk. 1", "1", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 24", "7", 0⟩, ⟨"§ 24", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250165505
