import DkLaw.Basic
import DkLaw.D.A20260040229
import DkLaw.D.A20260097529

namespace DkLaw.C.B20220020205
open DkLaw

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260040229", "83 a", 0⟩, ⟨"§ 2, stk. 2", "A20260040229", "99 a", 0⟩, ⟨"§ 2, stk. 2", "A20260040229", "99 b", 0⟩, ⟨"§ 2, stk. 2", "A20260040229", "101", 0⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097529", "20", 0⟩, ⟨"§ 1, stk. 2", "A20260097529", "1", 0⟩, ⟨"§ 1, stk. 2", "A20260097529", "1 a", 0⟩, ⟨"§ 1, stk. 2", "A20260097529", "1 b", 0⟩, ⟨"§ 1, stk. 3", "A20260097529", "1", 0⟩, ⟨"§ 1, stk. 3", "A20260097529", "1 b", 0⟩, ⟨"§ 1, stk. 3", "A20260097529", "1 a", 0⟩, ⟨"§ 6", "A20260097529", "15", 0⟩, ⟨"§ 14", "A20260097529", "1 a", 0⟩, ⟨"§ 15, stk. 1", "A20260097529", "1", 0⟩, ⟨"§ 15, stk. 1", "A20260097529", "1 a", 0⟩, ⟨"§ 15, stk. 1", "A20260097529", "1 b", 0⟩, ⟨"§ 17, stk. 1", "A20260097529", "1", 0⟩, ⟨"§ 17, stk. 1", "A20260097529", "1 a", 0⟩, ⟨"§ 17, stk. 1", "A20260097529", "1 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260097529", "21 a", 1⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.B20220020205
