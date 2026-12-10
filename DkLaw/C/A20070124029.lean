import DkLaw.Basic
import DkLaw.D.A20250122829

namespace DkLaw.C.A20070124029
open DkLaw

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 8 a, stk. 1", "A20250122829", "13", 0⟩, ⟨"§ 8 a, stk. 1", "A20250122829", "40", 0⟩, ⟨"§ 8 a, stk. 1", "A20250122829", "46", 0⟩, ⟨"§ 8 a, stk. 2", "A20250122829", "48", 0⟩, ⟨"§ 8 a, stk. 2", "A20250122829", "49", 0⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := [⟨"§ 8 a, stk. 1", "A20250122829 § 46", "repealed_para"⟩]
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.A20070124029
