import DkLaw.Basic

namespace DkLaw.D.B20050135805
open DkLaw

def law : Law :=
  ⟨"B20050135805", "/eli/lta/2005/1358", "BEKH",
   "Bekendtgørelse om udlevering af naturalieydelser til asylansøgere m.fl.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "6", 0⟩, ⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "4", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 2", "8", 1⟩, ⟨"§ 7, stk. 2", "8", 2⟩, ⟨"§ 7, stk. 2", "8", 5⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "8", 3⟩, ⟨"§ 7, stk. 2", "8", 4⟩, ⟨"§ 7, stk. 3", "2", 0⟩, ⟨"§ 7, stk. 3", "6", 0⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 3", "4", 0⟩, ⟨"§ 8, stk. 4", "5", 0⟩, ⟨"§ 8, stk. 5", "6", 0⟩, ⟨"§ 9", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20050135805
