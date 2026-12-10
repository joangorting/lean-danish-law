import DkLaw.Basic
import DkLaw.D.A20240019929

namespace DkLaw.C.B20170152005
open DkLaw

def extRefs_A20240019929_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20240019929", "3 a", 2⟩, ⟨"§ 3, stk. 1", "A20240019929", "3 a", 2⟩]
def expectedExtFaults_A20240019929_0 : List ParaFault := []
theorem ext_verified_A20240019929_0 : checkExtParaRefsTo DkLaw.D.A20240019929.law extRefs_A20240019929_0 = expectedExtFaults_A20240019929_0 := by decide +kernel

end DkLaw.C.B20170152005
