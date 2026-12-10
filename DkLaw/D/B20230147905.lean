import DkLaw.Basic

namespace DkLaw.D.B20230147905
open DkLaw

def law : Law :=
  ⟨"B20230147905", "/eli/lta/2023/1479", "BEKH",
   "Bekendtgørelse om våben og ammunition der må anvendes til jagt m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 4, stk. 3", "5", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "1", 5⟩, ⟨"§ 7, stk. 1", "2", 2⟩, ⟨"§ 7, stk. 1", "2", 4⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 1", "1", 4⟩, ⟨"§ 8, stk. 1", "1", 5⟩, ⟨"§ 8, stk. 1", "1", 6⟩, ⟨"§ 8, stk. 1", "1", 7⟩, ⟨"§ 8, stk. 1", "2", 3⟩, ⟨"§ 8, stk. 1", "2", 4⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 1", "1", 1⟩, ⟨"§ 8, stk. 1", "2", 1⟩, ⟨"§ 8, stk. 1", "2", 2⟩, ⟨"§ 8, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 1", "3", 2⟩, ⟨"§ 8, stk. 1", "3", 3⟩, ⟨"§ 8, stk. 1", "3", 5⟩, ⟨"§ 8, stk. 1", "4", 3⟩, ⟨"§ 8, stk. 1", "4", 2⟩, ⟨"§ 9, stk. 3", "3", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230147905
