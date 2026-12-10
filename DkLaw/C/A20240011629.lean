import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260001329

namespace DkLaw.C.A20240011629
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 14 a, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 14 a, stk. 2", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20240011629
