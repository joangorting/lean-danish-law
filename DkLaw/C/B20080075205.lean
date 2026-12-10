import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20080075205
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230033929", "60", 1⟩, ⟨"§ 2, stk. 2", "A20230033929", "39", 1⟩, ⟨"§ 2, stk. 2", "A20230033929", "44", 0⟩, ⟨"§ 4", "A20230033929", "96", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20080075205
