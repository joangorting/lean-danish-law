import DkLaw.Basic
import DkLaw.D.A20070124029

namespace DkLaw.C.B20070011405
open DkLaw

def extRefs_A20070124029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20070124029", "2", 0⟩]
def expectedExtFaults_A20070124029_0 : List ParaFault := []
theorem ext_verified_A20070124029_0 : checkExtParaRefsTo DkLaw.D.A20070124029.law extRefs_A20070124029_0 = expectedExtFaults_A20070124029_0 := by decide +kernel

end DkLaw.C.B20070011405
