import DkLaw.Basic

namespace DkLaw.D.B20000038705
open DkLaw

def law : Law :=
  ⟨"B20000038705", "/eli/lta/2000/387", "BEKH",
   "Bekendtgørelse om firmaflyvning", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 8, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 4", "3", 1⟩, ⟨"§ 6, stk. 3", "8", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 1", "3", 3⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 2", "3", 4⟩, ⟨"§ 7, stk. 2", "4", 6⟩, ⟨"§ 7, stk. 2", "4", 8⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 3", "6", 3⟩, ⟨"§ 7, stk. 4", "6", 4⟩, ⟨"§ 8, stk. 2", "6", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20000038705
