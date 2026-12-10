import DkLaw.Basic
import DkLaw.D.A20260066329

namespace DkLaw.C.A20260033829
open DkLaw

def extRefs_A20260066329_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20260066329", "17", 2⟩]
def expectedExtFaults_A20260066329_0 : List ParaFault := []
theorem ext_verified_A20260066329_0 : checkExtParaRefsTo DkLaw.D.A20260066329.law extRefs_A20260066329_0 = expectedExtFaults_A20260066329_0 := by decide +kernel

end DkLaw.C.A20260033829
