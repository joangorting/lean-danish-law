import DkLaw.Basic
import DkLaw.D.A20260025729

namespace DkLaw.C.B20250170105
open DkLaw

def extRefs_A20260025729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260025729", "29", 2⟩]
def expectedExtFaults_A20260025729_0 : List ParaFault := []
theorem ext_verified_A20260025729_0 : checkExtParaRefsTo DkLaw.D.A20260025729.law extRefs_A20260025729_0 = expectedExtFaults_A20260025729_0 := by decide +kernel

end DkLaw.C.B20250170105
