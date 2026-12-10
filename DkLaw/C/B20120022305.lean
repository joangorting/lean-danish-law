import DkLaw.Basic
import DkLaw.D.A20250122829

namespace DkLaw.C.B20120022305
open DkLaw

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 5", "A20250122829", "11", 1⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20120022305
