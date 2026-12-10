import DkLaw.Basic
import DkLaw.D.A20260046329

namespace DkLaw.C.B20210176105
open DkLaw

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260046329", "7", 0⟩, ⟨"§ 5, stk. 2", "A20260046329", "92", 1⟩, ⟨"§ 5, stk. 4", "A20260046329", "75", 1⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

end DkLaw.C.B20210176105
