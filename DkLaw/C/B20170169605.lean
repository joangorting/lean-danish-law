import DkLaw.Basic
import DkLaw.D.A20240142029

namespace DkLaw.C.B20170169605
open DkLaw

def extRefs_A20240142029_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20240142029", "14", 1⟩]
def expectedExtFaults_A20240142029_0 : List ParaFault := []
theorem ext_verified_A20240142029_0 : checkExtParaRefsTo DkLaw.D.A20240142029.law extRefs_A20240142029_0 = expectedExtFaults_A20240142029_0 := by decide +kernel

end DkLaw.C.B20170169605
