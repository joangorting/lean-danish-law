import DkLaw.Basic

namespace DkLaw.D.B20240038305
open DkLaw

def law : Law :=
  ⟨"B20240038305", "/eli/lta/2024/383", "BEKH",
   "Bekendtgørelse for Grønland om eksamener m.v. for godkendte revisorer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 6, []⟩ .leaf) "18" ⟨"active", 8, []⟩ (.node .leaf "19" ⟨"active", 5, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 5, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 4, []⟩ .leaf)) "26" ⟨"active", 4, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 7, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 4", "1", 0⟩, ⟨"§ 3, stk. 1", "5", 1⟩, ⟨"§ 3, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 5", "6", 6⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 5⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 1", "1", 2⟩, ⟨"§ 10, stk. 1", "1", 3⟩, ⟨"§ 11, stk. 2", "17", 4⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 12, stk. 5", "6", 3⟩, ⟨"§ 15, stk. 1", "1", 2⟩, ⟨"§ 15, stk. 1", "12", 4⟩, ⟨"§ 16, stk. 1", "1", 3⟩, ⟨"§ 16, stk. 1", "12", 2⟩, ⟨"§ 16, stk. 1", "12", 3⟩, ⟨"§ 17, stk. 1", "1", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 5", "8", 3⟩, ⟨"§ 17, stk. 5", "12", 5⟩, ⟨"§ 17, stk. 5", "19", 0⟩, ⟨"§ 17, stk. 5", "20", 0⟩, ⟨"§ 17, stk. 6", "21", 0⟩, ⟨"§ 18, stk. 1", "1", 0⟩, ⟨"§ 18, stk. 1", "17", 1⟩, ⟨"§ 18, stk. 1", "17", 2⟩, ⟨"§ 18, stk. 2", "1", 0⟩, ⟨"§ 18, stk. 3", "1", 0⟩, ⟨"§ 18, stk. 8", "1", 0⟩, ⟨"§ 19, stk. 4", "19", 2⟩, ⟨"§ 21, stk. 1", "1", 0⟩, ⟨"§ 21, stk. 2", "1", 0⟩, ⟨"§ 21, stk. 3", "1", 0⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 21, stk. 4", "21", 2⟩, ⟨"§ 21, stk. 5", "21", 2⟩, ⟨"§ 24", "25", 0⟩, ⟨"§ 24", "27", 0⟩, ⟨"§ 25, stk. 1", "25", 2⟩, ⟨"§ 26, stk. 2", "12", 3⟩, ⟨"§ 26, stk. 3", "2", 1⟩, ⟨"§ 26, stk. 3", "6", 7⟩, ⟨"§ 26, stk. 3", "11", 1⟩, ⟨"§ 26, stk. 3", "11", 3⟩, ⟨"§ 26, stk. 3", "11", 4⟩, ⟨"§ 26, stk. 3", "13", 1⟩, ⟨"§ 26, stk. 3", "17", 0⟩, ⟨"§ 26, stk. 3", "22", 0⟩, ⟨"§ 26, stk. 4", "1", 0⟩, ⟨"§ 27, stk. 1", "25", 1⟩, ⟨"§ 27, stk. 1", "6", 3⟩, ⟨"§ 28", "8", 1⟩, ⟨"§ 28", "25", 0⟩, ⟨"§ 28", "26", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240038305
