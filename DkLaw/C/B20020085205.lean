import DkLaw.Basic
import DkLaw.D.A20240104529
import DkLaw.D.A20250129429

namespace DkLaw.C.B20020085205
open DkLaw

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240104529", "40", 0⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := []
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250129429", "71", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20020085205
