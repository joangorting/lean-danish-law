import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20050123105
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20230033929", "60", 0⟩, ⟨"§ 7, stk. 1", "A20230033929", "7", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20050123105
