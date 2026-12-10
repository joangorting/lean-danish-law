import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.A20190009029
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 57, stk. 2", "A20250129429", "299 b", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20190009029
