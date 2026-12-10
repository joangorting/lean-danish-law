import DkLaw.Basic
import DkLaw.D.A20200039029

namespace DkLaw.C.B20230003605
open DkLaw

def extRefs_A20200039029_0 : List ExtParaRef := [⟨"§ 75, stk. 1", "A20200039029", "11", 1⟩, ⟨"§ 75, stk. 1", "A20200039029", "11", 2⟩]
def expectedExtFaults_A20200039029_0 : List ParaFault := []
theorem ext_verified_A20200039029_0 : checkExtParaRefsTo DkLaw.D.A20200039029.law extRefs_A20200039029_0 = expectedExtFaults_A20200039029_0 := by decide +kernel

end DkLaw.C.B20230003605
