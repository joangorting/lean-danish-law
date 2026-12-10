import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.B20120008305
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20120008305
