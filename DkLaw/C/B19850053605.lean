import DkLaw.Basic
import DkLaw.D.A20170051029
import DkLaw.D.A20260001329

namespace DkLaw.C.B19850053605
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20170051029", "4", 5⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260001329", "16", 0⟩, ⟨"§ 3, stk. 3", "A20260001329", "16", 7⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B19850053605
