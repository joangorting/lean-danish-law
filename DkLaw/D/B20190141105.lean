import DkLaw.Basic

namespace DkLaw.D.B20190141105
open DkLaw

def law : Law :=
  ⟨"B20190141105", "/eli/lta/2019/1411", "BEKH",
   "Bekendtgørelse om undtagelser for større nye anlæg i naturgasinfrastrukturen", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "4", 0⟩, ⟨"§ 3", "6", 0⟩, ⟨"§ 5, stk. 1", "10", 0⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 1", "10", 0⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 4", "6", 4⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 1", "10", 0⟩, ⟨"§ 7, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 3", "3", 0⟩, ⟨"§ 11, stk. 4", "3", 0⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190141105
