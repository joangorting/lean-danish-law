import DkLaw.Basic
import DkLaw.D.A20250122829

namespace DkLaw.C.B20080104905
open DkLaw

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 1", "A20250122829", "12", 3⟩, ⟨"§ 1", "A20250122829", "12", 5⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20080104905
