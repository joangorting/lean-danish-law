import DkLaw.Basic
import DkLaw.D.A20240025429

namespace DkLaw.C.B20140154705
open DkLaw

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240025429", "46", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

end DkLaw.C.B20140154705
