import DkLaw.Basic
import DkLaw.D.A20260066829

namespace DkLaw.C.B20160089905
open DkLaw

def extRefs_A20260066829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260066829", "2", 0⟩]
def expectedExtFaults_A20260066829_0 : List ParaFault := []
theorem ext_verified_A20260066829_0 : checkExtParaRefsTo DkLaw.D.A20260066829.law extRefs_A20260066829_0 = expectedExtFaults_A20260066829_0 := by decide +kernel

end DkLaw.C.B20160089905
