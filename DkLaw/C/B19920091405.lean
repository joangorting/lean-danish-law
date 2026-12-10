import DkLaw.Basic
import DkLaw.D.A20250099529

namespace DkLaw.C.B19920091405
open DkLaw

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 3", "A20250099529", "7", 0⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

end DkLaw.C.B19920091405
