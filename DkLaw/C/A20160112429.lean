import DkLaw.Basic
import DkLaw.D.A20170051129
import DkLaw.D.A20260001329

namespace DkLaw.C.A20160112429
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20170051129", "52", 0⟩, ⟨"§ 1, stk. 8", "A20170051129", "52", 0⟩, ⟨"§ 2, stk. 1", "A20170051129", "10", 0⟩, ⟨"§ 2, stk. 3", "A20170051129", "10", 0⟩, ⟨"§ 2, stk. 6", "A20170051129", "20", 0⟩, ⟨"§ 2, stk. 6", "A20170051129", "24", 0⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 12", "A20260001329", "67", 3⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20160112429
