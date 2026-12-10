import DkLaw.Basic
import DkLaw.D.A20260046829

namespace DkLaw.C.B20130078205
open DkLaw

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260046829", "3", 1⟩, ⟨"§ 3", "A20260046829", "3", 1⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.B20130078205
