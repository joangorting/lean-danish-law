import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.B20030008703
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250129429", "110 c", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20030008703
