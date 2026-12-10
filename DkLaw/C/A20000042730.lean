import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.A20000042730
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260095329", "7", 0⟩, ⟨"§ 4, stk. 4", "A20260095329", "7", 1⟩, ⟨"§ 4, stk. 4", "A20260095329", "7", 2⟩, ⟨"§ 4, stk. 4", "A20260095329", "9", 2⟩, ⟨"§ 4, stk. 5", "A20260095329", "7", 0⟩, ⟨"§ 4, stk. 5", "A20260095329", "48 e", 1⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.A20000042730
