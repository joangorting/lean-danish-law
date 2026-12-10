import DkLaw.Basic
import DkLaw.D.A20240104029

namespace DkLaw.C.A20240046829
open DkLaw

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20240104029", "7", 2⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

end DkLaw.C.A20240046829
