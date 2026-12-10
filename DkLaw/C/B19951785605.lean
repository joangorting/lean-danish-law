import DkLaw.Basic
import DkLaw.D.A20260001329

namespace DkLaw.C.B19951785605
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 12, stk. 4", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B19951785605
