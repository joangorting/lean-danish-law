import DkLaw.Basic
import DkLaw.D.A20260001329

namespace DkLaw.C.B20210039605
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260001329", "68", 2⟩, ⟨"§ 1, stk. 2", "A20260001329", "60", 0⟩, ⟨"§ 2, stk. 1", "A20260001329", "60", 0⟩, ⟨"Indledning (hjemmel)", "A20260001329", "68", 1⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20210039605
