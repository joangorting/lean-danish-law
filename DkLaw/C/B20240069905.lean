import DkLaw.Basic
import DkLaw.D.A20260064429

namespace DkLaw.C.B20240069905
open DkLaw

def extRefs_A20260064429_0 : List ExtParaRef := [⟨"§ 2", "A20260064429", "7", 0⟩]
def expectedExtFaults_A20260064429_0 : List ParaFault := []
theorem ext_verified_A20260064429_0 : checkExtParaRefsTo DkLaw.D.A20260064429.law extRefs_A20260064429_0 = expectedExtFaults_A20260064429_0 := by decide +kernel

end DkLaw.C.B20240069905
