import DkLaw.Basic
import DkLaw.D.A20260097529

namespace DkLaw.C.A20260037929
open DkLaw

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 9 c, stk. 1", "A20260097529", "25", 0⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.A20260037929
