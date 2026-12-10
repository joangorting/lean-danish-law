import DkLaw.Basic

namespace DkLaw.D.B20160141405
open DkLaw

def law : Law :=
  ⟨"B20160141405", "/eli/lta/2016/1414", "BEKH",
   "Bekendtgørelse om indberetning og offentliggørelse af oplysninger for Lønmodtagernes Dyrtidsfond", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 1", "6", 0⟩, ⟨"§ 2, stk. 1", "7", 0⟩, ⟨"§ 2, stk. 1", "8", 0⟩, ⟨"§ 2, stk. 2", "9", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 1", "4", 4⟩, ⟨"§ 4, stk. 1", "4", 5⟩, ⟨"§ 5, stk. 2", "9", 2⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 1", "7", 3⟩, ⟨"§ 7, stk. 1", "7", 4⟩, ⟨"§ 7, stk. 1", "7", 5⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 2", "2", 1⟩, ⟨"§ 9, stk. 3", "2", 1⟩, ⟨"§ 9, stk. 4", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160141405
