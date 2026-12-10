import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.B19930012403
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250129429", "110 c", 2⟩, ⟨"§ 6", "A20250129429", "75", 1⟩, ⟨"§ 6", "A20250129429", "76", 1⟩, ⟨"§ 6", "A20250129429", "76", 3⟩, ⟨"§ 6", "A20250129429", "76", 4⟩, ⟨"§ 6", "A20250129429", "76", 5⟩, ⟨"§ 6", "A20250129429", "77", 1⟩, ⟨"§ 6", "A20250129429", "77", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B19930012403
