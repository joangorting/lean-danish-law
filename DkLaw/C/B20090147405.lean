import DkLaw.Basic
import DkLaw.D.A20250116429

namespace DkLaw.C.B20090147405
open DkLaw

def extRefs_A20250116429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250116429", "2 b", 1⟩, ⟨"§ 1, stk. 2", "A20250116429", "2 b", 2⟩]
def expectedExtFaults_A20250116429_0 : List ParaFault := []
theorem ext_verified_A20250116429_0 : checkExtParaRefsTo DkLaw.D.A20250116429.law extRefs_A20250116429_0 = expectedExtFaults_A20250116429_0 := by decide +kernel

end DkLaw.C.B20090147405
