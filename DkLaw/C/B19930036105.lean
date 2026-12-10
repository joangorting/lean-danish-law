import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.B19930036105
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240092729", "3", 2⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B19930036105
