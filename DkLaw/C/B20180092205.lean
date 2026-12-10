import DkLaw.Basic
import DkLaw.D.A20180111529

namespace DkLaw.C.B20180092205
open DkLaw

def extRefs_A20180111529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20180111529", "46", 0⟩, ⟨"§ 5, stk. 1", "A20180111529", "52", 0⟩, ⟨"§ 7, stk. 1", "A20180111529", "49", 1⟩]
def expectedExtFaults_A20180111529_0 : List ParaFault := []
theorem ext_verified_A20180111529_0 : checkExtParaRefsTo DkLaw.D.A20180111529.law extRefs_A20180111529_0 = expectedExtFaults_A20180111529_0 := by decide +kernel

end DkLaw.C.B20180092205
