import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20250160705
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 3", "A20230033929", "50 a", 0⟩, ⟨"§ 44, stk. 1", "A20230033929", "50 a", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20250160705
