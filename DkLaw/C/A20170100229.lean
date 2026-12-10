import DkLaw.Basic
import DkLaw.D.A20080090729

namespace DkLaw.C.A20170100229
open DkLaw

def extRefs_A20080090729_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20080090729", "5", 0⟩]
def expectedExtFaults_A20080090729_0 : List ParaFault := []
theorem ext_verified_A20080090729_0 : checkExtParaRefsTo DkLaw.D.A20080090729.law extRefs_A20080090729_0 = expectedExtFaults_A20080090729_0 := by decide +kernel

end DkLaw.C.A20170100229
