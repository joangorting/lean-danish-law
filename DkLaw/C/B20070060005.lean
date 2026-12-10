import DkLaw.Basic
import DkLaw.D.A20260001329

namespace DkLaw.C.B20070060005
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 1", "A20260001329", "4", 2⟩, ⟨"§ 1", "A20260001329", "4", 3⟩, ⟨"§ 5, stk. 1", "A20260001329", "4", 3⟩, ⟨"§ 6, stk. 1", "A20260001329", "4", 3⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20070060005
