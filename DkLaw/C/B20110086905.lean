import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20110086905
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "8", 0⟩, ⟨"§ 1, stk. 4", "A20230033929", "2", 0⟩, ⟨"§ 17, stk. 2", "A20230033929", "83", 0⟩, ⟨"§ 33, stk. 2", "A20230033929", "18", 0⟩, ⟨"§ 39", "A20230033929", "57", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20110086905
