import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260001329

namespace DkLaw.C.A20250000529
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 11, stk. 5", "A20250033129", "143", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260001329", "60", 0⟩, ⟨"§ 11, stk. 6", "A20260001329", "60", 0⟩, ⟨"§ 13, stk. 1", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20250000529
