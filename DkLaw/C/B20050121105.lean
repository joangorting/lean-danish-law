import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20050121105
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "51", 0⟩, ⟨"§ 1, stk. 2", "A20230033929", "51", 0⟩, ⟨"§ 4, stk. 3", "A20230033929", "26", 0⟩, ⟨"§ 4, stk. 4", "A20230033929", "26", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20050121105
