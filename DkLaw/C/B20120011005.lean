import DkLaw.Basic
import DkLaw.D.A20210128429

namespace DkLaw.C.B20120011005
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20210128429", "3", 0⟩, ⟨"§ 6, stk. 1", "A20210128429", "4", 0⟩, ⟨"§ 6, stk. 1", "A20210128429", "4 a", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

end DkLaw.C.B20120011005
