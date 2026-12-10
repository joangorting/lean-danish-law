import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.A20170038130
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240092729", "50", 0⟩, ⟨"§ 2, stk. 1", "A20240092729", "65", 1⟩, ⟨"§ 2, stk. 1", "A20240092729", "65", 2⟩, ⟨"§ 2, stk. 1", "A20240092729", "65", 3⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.A20170038130
