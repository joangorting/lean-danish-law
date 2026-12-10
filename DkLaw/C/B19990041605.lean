import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.B19990041605
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 9, stk. 6", "A20260095329", "46", 0⟩, ⟨"§ 21, stk. 4", "A20260095329", "46", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B19990041605
