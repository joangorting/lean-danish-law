import DkLaw.Basic

namespace DkLaw.D.B20240052305
open DkLaw

def law : Law :=
  ⟨"B20240052305", "/eli/lta/2024/523", "BEKH",
   "Bekendtgørelse om register over godkendte revisorer og revisionsvirksomheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 5, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 3, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 7, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "10", 0⟩, ⟨"§ 5, stk. 4", "6", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 2", "17", 1⟩, ⟨"§ 6, stk. 3", "2", 0⟩, ⟨"§ 6, stk. 4", "2", 0⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 5", "2", 0⟩, ⟨"§ 6, stk. 6", "2", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 3⟩, ⟨"§ 7, stk. 1", "6", 4⟩, ⟨"§ 7, stk. 1", "6", 5⟩, ⟨"§ 7, stk. 1", "6", 6⟩, ⟨"§ 7, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 2", "5", 2⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 3", "3", 0⟩, ⟨"§ 8, stk. 4", "3", 0⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "5", 3⟩, ⟨"§ 10, stk. 2", "5", 3⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 17, stk. 1", "14", 0⟩, ⟨"§ 17, stk. 1", "18", 0⟩, ⟨"§ 17, stk. 1", "19", 0⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 1", "2", 0⟩, ⟨"§ 18, stk. 2", "17", 3⟩, ⟨"§ 18, stk. 2", "14", 0⟩, ⟨"§ 18, stk. 3", "14", 0⟩, ⟨"§ 18, stk. 4", "14", 0⟩, ⟨"§ 18, stk. 5", "14", 0⟩, ⟨"§ 19, stk. 1", "18", 3⟩, ⟨"§ 19, stk. 1", "18", 4⟩, ⟨"§ 19, stk. 1", "18", 5⟩, ⟨"§ 19, stk. 1", "17", 2⟩, ⟨"§ 19, stk. 2", "14", 0⟩, ⟨"§ 19, stk. 2", "18", 3⟩, ⟨"§ 19, stk. 2", "18", 4⟩, ⟨"§ 19, stk. 2", "18", 5⟩, ⟨"§ 19, stk. 2", "17", 3⟩, ⟨"§ 20", "15", 0⟩, ⟨"§ 20", "16", 0⟩, ⟨"§ 20", "17", 3⟩, ⟨"§ 21, stk. 1", "15", 0⟩, ⟨"§ 21, stk. 1", "16", 1⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22", "7", 1⟩, ⟨"§ 22", "10", 1⟩, ⟨"§ 22", "7", 2⟩, ⟨"§ 22", "10", 2⟩, ⟨"§ 23, stk. 1", "19", 0⟩, ⟨"§ 23, stk. 1", "20", 0⟩, ⟨"§ 23, stk. 2", "14", 0⟩, ⟨"§ 23, stk. 3", "14", 0⟩, ⟨"§ 24, stk. 1", "22", 0⟩, ⟨"§ 24, stk. 1", "23", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240052305
