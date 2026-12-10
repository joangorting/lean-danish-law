import DkLaw.Basic
import DkLaw.D.A20250064729

namespace DkLaw.C.B20240149005
open DkLaw

def extRefs_A20250064729_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250064729", "8", 0⟩]
def expectedExtFaults_A20250064729_0 : List ParaFault := []
theorem ext_verified_A20250064729_0 : checkExtParaRefsTo DkLaw.D.A20250064729.law extRefs_A20250064729_0 = expectedExtFaults_A20250064729_0 := by decide +kernel

end DkLaw.C.B20240149005
