import DkLaw.Basic
import DkLaw.D.A20050053730
import DkLaw.D.A20260001329

namespace DkLaw.C.A20190065529
open DkLaw

def extRefs_A20050053730_0 : List ExtParaRef := [⟨"§ 14, stk. 4", "A20050053730", "83", 0⟩, ⟨"§ 14, stk. 7", "A20050053730", "83", 0⟩]
def expectedExtFaults_A20050053730_0 : List ParaFault := []
theorem ext_verified_A20050053730_0 : checkExtParaRefsTo DkLaw.D.A20050053730.law extRefs_A20050053730_0 = expectedExtFaults_A20050053730_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260001329", "60", 0⟩, ⟨"§ 3, stk. 3", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20190065529
