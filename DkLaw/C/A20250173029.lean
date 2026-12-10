import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.A20250173029
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 11, stk. 5", "A20250129429", "7", 1⟩, ⟨"§ 11, stk. 5", "A20250129429", "7", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20250173029
