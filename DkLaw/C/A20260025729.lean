import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.A20260025729
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 24, stk. 4", "A20250129429", "152", 0⟩, ⟨"§ 24, stk. 4", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20260025729
