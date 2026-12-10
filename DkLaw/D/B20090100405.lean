import DkLaw.Basic

namespace DkLaw.D.B20090100405
open DkLaw

def law : Law :=
  ⟨"B20090100405", "/eli/lta/2009/1004", "BEKH",
   "Bekendtgørelse om udviklingsråd som led i kommunalreformen", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 8, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 5", "2", 1⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 4, stk. 3", "2", 3⟩, ⟨"§ 4, stk. 3", "2", 4⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "3", 0⟩, ⟨"§ 6, stk. 4", "4", 0⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 6, stk. 6", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090100405
