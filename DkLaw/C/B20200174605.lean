import DkLaw.Basic
import DkLaw.D.A20250099429

namespace DkLaw.C.B20200174605
open DkLaw

def extRefs_A20250099429_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20250099429", "9", 1⟩, ⟨"§ 25, stk. 1", "A20250099429", "25", 1⟩, ⟨"§ 36, stk. 2", "A20250099429", "58", 12⟩]
def expectedExtFaults_A20250099429_0 : List ParaFault := []
theorem ext_verified_A20250099429_0 : checkExtParaRefsTo DkLaw.D.A20250099429.law extRefs_A20250099429_0 = expectedExtFaults_A20250099429_0 := by decide +kernel

end DkLaw.C.B20200174605
