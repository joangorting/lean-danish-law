import DkLaw.Basic
import DkLaw.D.A20260001329

namespace DkLaw.C.B20210111405
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260001329", "65 e", 0⟩, ⟨"§ 6, stk. 1", "A20260001329", "65 e", 0⟩, ⟨"§ 6, stk. 2", "A20260001329", "65 e", 0⟩, ⟨"§ 10", "A20260001329", "65 e", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20210111405
