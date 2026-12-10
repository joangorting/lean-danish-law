import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.A20220140030
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 14, stk. 3", "A20260054429", "28", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.A20220140030
