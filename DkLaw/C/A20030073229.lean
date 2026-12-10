import DkLaw.Basic
import DkLaw.D.A20250174129
import DkLaw.D.A20260001329

namespace DkLaw.C.A20030073229
open DkLaw

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20250174129", "38", 0⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 16, stk. 4", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20030073229
