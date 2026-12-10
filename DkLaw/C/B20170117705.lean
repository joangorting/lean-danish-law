import DkLaw.Basic
import DkLaw.D.A20260046429

namespace DkLaw.C.B20170117705
open DkLaw

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 1", "A20260046429", "19", 0⟩, ⟨"§ 2", "A20260046429", "17", 0⟩, ⟨"§ 3, stk. 1", "A20260046429", "1", 3⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.B20170117705
