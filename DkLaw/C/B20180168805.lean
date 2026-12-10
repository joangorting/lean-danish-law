import DkLaw.Basic
import DkLaw.D.A20240006229
import DkLaw.D.A20240006429

namespace DkLaw.C.B20180168805
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240006229", "34 d", 0⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20240006429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240006429", "3", 3⟩, ⟨"§ 3, stk. 1", "A20240006429", "3", 0⟩]
def expectedExtFaults_A20240006429_0 : List ParaFault := []
theorem ext_verified_A20240006429_0 : checkExtParaRefsTo DkLaw.D.A20240006429.law extRefs_A20240006429_0 = expectedExtFaults_A20240006429_0 := by decide +kernel

end DkLaw.C.B20180168805
