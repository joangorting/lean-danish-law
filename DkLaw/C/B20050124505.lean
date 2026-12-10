import DkLaw.Basic
import DkLaw.D.A20230033929

namespace DkLaw.C.B20050124505
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230033929", "85", 1⟩, ⟨"§ 4, stk. 5", "A20230033929", "85", 1⟩, ⟨"§ 11", "A20230033929", "87", 1⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20050124505
