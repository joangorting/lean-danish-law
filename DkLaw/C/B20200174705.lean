import DkLaw.Basic
import DkLaw.D.A20250099429

namespace DkLaw.C.B20200174705
open DkLaw

def extRefs_A20250099429_0 : List ExtParaRef := [⟨"§ 13", "A20250099429", "18", 1⟩, ⟨"§ 17, stk. 1", "A20250099429", "25", 1⟩, ⟨"§ 36", "A20250099429", "47", 1⟩, ⟨"§ 53, stk. 2", "A20250099429", "58", 12⟩]
def expectedExtFaults_A20250099429_0 : List ParaFault := []
theorem ext_verified_A20250099429_0 : checkExtParaRefsTo DkLaw.D.A20250099429.law extRefs_A20250099429_0 = expectedExtFaults_A20250099429_0 := by decide +kernel

end DkLaw.C.B20200174705
