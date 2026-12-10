import DkLaw.Basic
import DkLaw.D.A20230063929

namespace DkLaw.C.B19960064105
open DkLaw

def extRefs_A20230063929_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20230063929", "1", 1⟩]
def expectedExtFaults_A20230063929_0 : List ParaFault := []
theorem ext_verified_A20230063929_0 : checkExtParaRefsTo DkLaw.D.A20230063929.law extRefs_A20230063929_0 = expectedExtFaults_A20230063929_0 := by decide +kernel

end DkLaw.C.B19960064105
