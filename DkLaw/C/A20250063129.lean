import DkLaw.Basic
import DkLaw.D.A20260001329

namespace DkLaw.C.A20250063129
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260001329", "60", 0⟩, ⟨"§ 2", "A20260001329", "60", 0⟩, ⟨"§ 2", "A20260001329", "60 a", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20250063129
