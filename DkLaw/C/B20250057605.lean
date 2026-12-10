import DkLaw.Basic
import DkLaw.D.A20230000429

namespace DkLaw.C.B20250057605
open DkLaw

def extRefs_A20230000429_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20230000429", "21", 0⟩]
def expectedExtFaults_A20230000429_0 : List ParaFault := []
theorem ext_verified_A20230000429_0 : checkExtParaRefsTo DkLaw.D.A20230000429.law extRefs_A20230000429_0 = expectedExtFaults_A20230000429_0 := by decide +kernel

end DkLaw.C.B20250057605
