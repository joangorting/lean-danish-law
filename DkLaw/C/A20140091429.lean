import DkLaw.Basic
import DkLaw.D.A20260001329

namespace DkLaw.C.A20140091429
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20260001329", "60", 0⟩, ⟨"§ 23, stk. 2", "A20260001329", "60", 0⟩, ⟨"§ 53, stk. 3", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20140091429
