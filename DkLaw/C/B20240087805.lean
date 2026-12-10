import DkLaw.Basic
import DkLaw.D.A20220001029

namespace DkLaw.C.B20240087805
open DkLaw

def extRefs_A20220001029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20220001029", "8 b", 0⟩, ⟨"§ 2, stk. 1", "A20220001029", "8 b", 1⟩]
def expectedExtFaults_A20220001029_0 : List ParaFault := []
theorem ext_verified_A20220001029_0 : checkExtParaRefsTo DkLaw.D.A20220001029.law extRefs_A20220001029_0 = expectedExtFaults_A20220001029_0 := by decide +kernel

end DkLaw.C.B20240087805
