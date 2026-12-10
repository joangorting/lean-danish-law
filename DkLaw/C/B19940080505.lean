import DkLaw.Basic
import DkLaw.D.A20210128429

namespace DkLaw.C.B19940080505
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20210128429", "6 a", 0⟩, ⟨"§ 5, stk. 1", "A20210128429", "7", 0⟩, ⟨"§ 5, stk. 1", "A20210128429", "8", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := [⟨"§ 5, stk. 1", "A20210128429 § 6 a", "repealed_para"⟩]
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

end DkLaw.C.B19940080505
