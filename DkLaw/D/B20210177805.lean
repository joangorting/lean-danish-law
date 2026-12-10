import DkLaw.Basic

namespace DkLaw.D.B20210177805
open DkLaw

def law : Law :=
  ⟨"B20210177805", "/eli/lta/2021/1778", "BEKH",
   "Bekendtgørelse om MitID til privatpersoner", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 7, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "8", 0⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 1", "6", 0⟩, ⟨"§ 2, stk. 1", "7", 0⟩, ⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 3", "3", 4⟩, ⟨"§ 4, stk. 4", "8", 0⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 5", "3", 0⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "3", 0⟩, ⟨"§ 6, stk. 4", "5", 0⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 9, stk. 2", "3", 0⟩, ⟨"§ 9, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 4", "8", 0⟩, ⟨"§ 9, stk. 4", "9", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210177805
