import DkLaw.Basic
import DkLaw.D.A20250011829

namespace DkLaw.C.B20060145605
open DkLaw

def extRefs_A20250011829_0 : List ExtParaRef := [⟨"§ 1", "A20250011829", "7 d", 0⟩, ⟨"§ 2, stk. 5", "A20250011829", "7 d", 0⟩]
def expectedExtFaults_A20250011829_0 : List ParaFault := []
theorem ext_verified_A20250011829_0 : checkExtParaRefsTo DkLaw.D.A20250011829.law extRefs_A20250011829_0 = expectedExtFaults_A20250011829_0 := by decide +kernel

end DkLaw.C.B20060145605
