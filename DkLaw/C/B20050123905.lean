import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20050123905
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "7", 0⟩, ⟨"§ 3", "A20230033929", "8", 0⟩, ⟨"§ 3", "A20230033929", "58", 0⟩, ⟨"§ 10", "A20230033929", "7", 0⟩, ⟨"§ 21, stk. 1", "A20230033929", "8", 0⟩, ⟨"§ 28", "A20230033929", "61", 0⟩, ⟨"§ 31", "A20230033929", "27", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20050123905
