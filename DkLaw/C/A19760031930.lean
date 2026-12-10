import DkLaw.Basic
import DkLaw.D.A20230038629

namespace DkLaw.C.A19760031930
open DkLaw

def extRefs_A20230038629_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20230038629", "19", 0⟩]
def expectedExtFaults_A20230038629_0 : List ParaFault := []
theorem ext_verified_A20230038629_0 : checkExtParaRefsTo DkLaw.D.A20230038629.law extRefs_A20230038629_0 = expectedExtFaults_A20230038629_0 := by decide +kernel

end DkLaw.C.A19760031930
