import DkLaw.Basic
import DkLaw.D.A20260040229
import DkLaw.D.A20260046429

namespace DkLaw.C.B20250170005
open DkLaw

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 1", "A20260040229", "7", 2⟩, ⟨"§ 1", "A20260040229", "7", 1⟩, ⟨"§ 2, stk. 1", "A20260040229", "99 a", 0⟩, ⟨"§ 3, stk. 1", "A20260040229", "99 a", 0⟩, ⟨"§ 4, stk. 1", "A20260040229", "99 a", 0⟩, ⟨"§ 4, stk. 2", "A20260040229", "99 a", 0⟩, ⟨"§ 7", "A20260040229", "99 a", 0⟩, ⟨"§ 8, stk. 1", "A20260040229", "99 a", 8⟩, ⟨"§ 8, stk. 1", "A20260040229", "99 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260040229", "99 a", 9⟩, ⟨"Indledning (hjemmel)", "A20260040229", "99 a", 10⟩, ⟨"Indledning (hjemmel)", "A20260040229", "99 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260040229", "164", 4⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260046429", "26", 4⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.B20250170005
