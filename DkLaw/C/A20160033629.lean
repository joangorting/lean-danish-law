import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20250122829

namespace DkLaw.C.A20160033629
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20210128429", "20", 0⟩, ⟨"§ 23, stk. 2", "A20210128429", "20", 0⟩, ⟨"§ 26", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 37", "A20250122829", "35 b", 3⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.A20160033629
