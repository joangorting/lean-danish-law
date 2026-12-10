import DkLaw.Basic
import DkLaw.D.A20210079429

namespace DkLaw.C.B20250039805
open DkLaw

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 4", "A20210079429", "39", 0⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := []
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

end DkLaw.C.B20250039805
