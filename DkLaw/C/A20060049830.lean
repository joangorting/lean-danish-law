import DkLaw.Basic
import DkLaw.D.A20210128429

namespace DkLaw.C.A20060049830
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 1", "A20210128429", "19", 0⟩, ⟨"§ 2", "A20210128429", "19", 0⟩, ⟨"§ 3", "A20210128429", "5", 0⟩, ⟨"§ 4, stk. 1", "A20210128429", "5", 0⟩, ⟨"§ 4, stk. 1", "A20210128429", "3", 0⟩, ⟨"§ 4, stk. 2", "A20210128429", "5", 0⟩, ⟨"§ 4, stk. 2", "A20210128429", "3", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

end DkLaw.C.A20060049830
