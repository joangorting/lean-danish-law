import DkLaw.Basic
import DkLaw.D.A20250036429

namespace DkLaw.C.B20110072305
open DkLaw

def extRefs_A20250036429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250036429", "1", 2⟩]
def expectedExtFaults_A20250036429_0 : List ParaFault := []
theorem ext_verified_A20250036429_0 : checkExtParaRefsTo DkLaw.D.A20250036429.law extRefs_A20250036429_0 = expectedExtFaults_A20250036429_0 := by decide +kernel

end DkLaw.C.B20110072305
