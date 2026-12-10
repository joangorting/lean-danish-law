import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.B20030108605
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 10", "A20250129429", "152", 0⟩, ⟨"§ 10", "A20250129429", "152 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20030108605
