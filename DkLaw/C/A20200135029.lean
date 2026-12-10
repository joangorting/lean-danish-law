import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.A20200135029
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 51 b, stk. 3", "A20250129429", "114", 1⟩, ⟨"§ 51 b, stk. 3", "A20250129429", "235", 1⟩, ⟨"§ 51 b, stk. 3", "A20250129429", "266 b", 0⟩, ⟨"§ 94, stk. 2", "A20250129429", "299 b", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20200135029
