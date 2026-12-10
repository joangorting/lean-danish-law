import DkLaw.Basic
import DkLaw.D.A20260062429

namespace DkLaw.C.A20220053729
open DkLaw

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260062429", "19", 1⟩, ⟨"§ 3, stk. 2", "A20260062429", "19", 2⟩, ⟨"§ 3, stk. 2", "A20260062429", "19", 3⟩, ⟨"§ 5, stk. 4", "A20260062429", "54", 0⟩, ⟨"§ 7, stk. 2", "A20260062429", "55", 0⟩, ⟨"§ 7, stk. 2", "A20260062429", "57", 0⟩, ⟨"§ 7, stk. 2", "A20260062429", "58", 0⟩, ⟨"§ 7, stk. 2", "A20260062429", "70", 0⟩, ⟨"§ 7, stk. 2", "A20260062429", "72", 0⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

end DkLaw.C.A20220053729
