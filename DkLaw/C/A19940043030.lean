import DkLaw.Basic
import DkLaw.D.A20140091429
import DkLaw.D.A20260001329

namespace DkLaw.C.A19940043030
open DkLaw

def extRefs_A20140091429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20140091429", "1", 0⟩, ⟨"§ 1, stk. 3", "A20140091429", "1", 0⟩, ⟨"§ 2, stk. 1", "A20140091429", "1", 0⟩, ⟨"§ 13, stk. 3", "A20140091429", "42", 0⟩, ⟨"§ 13, stk. 3", "A20140091429", "43", 2⟩, ⟨"§ 13, stk. 3", "A20140091429", "43", 3⟩, ⟨"§ 13, stk. 3", "A20140091429", "44", 1⟩, ⟨"§ 13, stk. 3", "A20140091429", "45", 0⟩, ⟨"§ 13, stk. 3", "A20140091429", "48", 0⟩, ⟨"§ 13, stk. 3", "A20140091429", "52", 3⟩, ⟨"§ 18, stk. 5", "A20140091429", "1", 0⟩, ⟨"§ 18, stk. 6", "A20140091429", "1", 0⟩, ⟨"§ 19, stk. 7", "A20140091429", "1", 0⟩, ⟨"§ 19, stk. 8", "A20140091429", "1", 0⟩]
def expectedExtFaults_A20140091429_0 : List ParaFault := []
theorem ext_verified_A20140091429_0 : checkExtParaRefsTo DkLaw.D.A20140091429.law extRefs_A20140091429_0 = expectedExtFaults_A20140091429_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A19940043030
