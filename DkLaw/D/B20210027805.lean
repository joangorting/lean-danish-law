import DkLaw.Basic

namespace DkLaw.D.B20210027805
open DkLaw

def law : Law :=
  ⟨"B20210027805", "/eli/lta/2021/278", "BEKH",
   "Bekendtgørelse om betaling for Ankenævnet på Energiområdet", "Energiankenævnsbekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 2", "1", 2⟩, ⟨"§ 5, stk. 2", "2", 2⟩, ⟨"§ 5, stk. 2", "3", 2⟩, ⟨"§ 5, stk. 3", "1", 2⟩, ⟨"§ 5, stk. 3", "2", 2⟩, ⟨"§ 5, stk. 3", "3", 2⟩, ⟨"§ 5, stk. 3", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210027805
