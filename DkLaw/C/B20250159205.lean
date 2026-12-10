import DkLaw.Basic
import DkLaw.D.A20260033829

namespace DkLaw.C.B20250159205
open DkLaw

def extRefs_A20260033829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260033829", "7", 0⟩, ⟨"§ 1, stk. 3", "A20260033829", "8", 0⟩, ⟨"§ 9", "A20260033829", "7", 0⟩, ⟨"§ 9", "A20260033829", "8", 0⟩]
def expectedExtFaults_A20260033829_0 : List ParaFault := []
theorem ext_verified_A20260033829_0 : checkExtParaRefsTo DkLaw.D.A20260033829.law extRefs_A20260033829_0 = expectedExtFaults_A20260033829_0 := by decide +kernel

end DkLaw.C.B20250159205
