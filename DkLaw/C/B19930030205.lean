import DkLaw.Basic
import DkLaw.D.A20260001329
import DkLaw.D.A20260044229

namespace DkLaw.C.B19930030205
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 24, stk. 3", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260044229", "2", 2⟩, ⟨"§ 23", "A20260044229", "81", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B19930030205
