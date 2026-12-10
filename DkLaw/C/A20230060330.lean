import DkLaw.Basic
import DkLaw.D.A20210068629

namespace DkLaw.C.A20230060330
open DkLaw

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20210068629", "5", 1⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

end DkLaw.C.A20230060330
