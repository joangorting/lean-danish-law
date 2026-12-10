import DkLaw.Basic

namespace DkLaw.D.B20240140305
open DkLaw

def law : Law :=
  ⟨"B20240140305", "/eli/lta/2024/1403", "BEKH",
   "Bekendtgørelse om kontributionsprincippet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 7, []⟩ .leaf) "3" ⟨"active", 11, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 12, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "6", 6⟩, ⟨"§ 2, stk. 2", "8", 2⟩, ⟨"§ 2, stk. 2", "9", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 7", "3", 0⟩, ⟨"§ 2, stk. 7", "9", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "6", 0⟩, ⟨"§ 4", "7", 0⟩, ⟨"§ 4", "8", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 6, stk. 8", "6", 6⟩, ⟨"§ 6, stk. 8", "6", 7⟩, ⟨"§ 6, stk. 9", "6", 7⟩, ⟨"§ 6, stk. 10", "2", 3⟩, ⟨"§ 6, stk. 11", "6", 6⟩, ⟨"§ 6, stk. 11", "6", 8⟩, ⟨"§ 6, stk. 11", "6", 9⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "8", 2⟩, ⟨"§ 9, stk. 1", "6", 6⟩, ⟨"§ 9, stk. 1", "6", 7⟩, ⟨"§ 9, stk. 1", "6", 8⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 3", "7", 5⟩, ⟨"§ 10", "2", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 1", "2", 2⟩, ⟨"§ 11, stk. 1", "2", 3⟩, ⟨"§ 11, stk. 1", "2", 4⟩, ⟨"§ 11, stk. 1", "2", 5⟩, ⟨"§ 11, stk. 1", "2", 6⟩, ⟨"§ 11, stk. 1", "2", 7⟩, ⟨"§ 11, stk. 1", "3", 1⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "6", 2⟩, ⟨"§ 11, stk. 1", "6", 3⟩, ⟨"§ 11, stk. 1", "6", 4⟩, ⟨"§ 11, stk. 1", "6", 5⟩, ⟨"§ 11, stk. 1", "6", 7⟩, ⟨"§ 11, stk. 1", "6", 8⟩, ⟨"§ 11, stk. 1", "6", 10⟩, ⟨"§ 11, stk. 1", "6", 11⟩, ⟨"§ 11, stk. 1", "6", 12⟩, ⟨"§ 11, stk. 1", "7", 1⟩, ⟨"§ 11, stk. 1", "7", 2⟩, ⟨"§ 11, stk. 1", "7", 3⟩, ⟨"§ 11, stk. 1", "7", 4⟩, ⟨"§ 11, stk. 1", "7", 5⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 1", "9", 1⟩, ⟨"§ 11, stk. 1", "9", 2⟩, ⟨"§ 11, stk. 1", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240140305
