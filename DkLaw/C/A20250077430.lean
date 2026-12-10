import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.A20250077430
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20250129429", "78", 2⟩, ⟨"§ 19, stk. 1", "A20250129429", "78", 2⟩, ⟨"§ 19, stk. 5", "A20250129429", "78", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20250077430
