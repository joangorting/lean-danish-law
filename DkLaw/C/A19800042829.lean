import DkLaw.Basic
import DkLaw.D.A20060022529

namespace DkLaw.C.A19800042829
open DkLaw

def extRefs_A20060022529_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20060022529", "27", 0⟩]
def expectedExtFaults_A20060022529_0 : List ParaFault := []
theorem ext_verified_A20060022529_0 : checkExtParaRefsTo DkLaw.D.A20060022529.law extRefs_A20060022529_0 = expectedExtFaults_A20060022529_0 := by decide +kernel

end DkLaw.C.A19800042829
