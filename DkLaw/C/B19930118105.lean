import DkLaw.Basic
import DkLaw.D.A20200202029

namespace DkLaw.C.B19930118105
open DkLaw

def extRefs_A20200202029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20200202029", "46", 1⟩, ⟨"§ 1, stk. 1", "A20200202029", "56", 1⟩]
def expectedExtFaults_A20200202029_0 : List ParaFault := []
theorem ext_verified_A20200202029_0 : checkExtParaRefsTo DkLaw.D.A20200202029.law extRefs_A20200202029_0 = expectedExtFaults_A20200202029_0 := by decide +kernel

end DkLaw.C.B19930118105
