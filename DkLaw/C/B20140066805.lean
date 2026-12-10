import DkLaw.Basic
import DkLaw.D.A20260044529

namespace DkLaw.C.B20140066805
open DkLaw

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260044529", "18", 3⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

end DkLaw.C.B20140066805
