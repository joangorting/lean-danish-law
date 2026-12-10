import DkLaw.Basic

namespace DkLaw.D.B20230000805
open DkLaw

def law : Law :=
  ⟨"B20230000805", "/eli/lta/2023/8", "BEKH",
   "Bekendtgørelse om godkendelse af desinfektionsmidler mv. i fødevarevirksomheder mv.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node .leaf "8" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 3", "3", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 3", "2", 2⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230000805
