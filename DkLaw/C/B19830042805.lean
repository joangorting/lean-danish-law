import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B19830042805
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240014729", "17", 0⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B19830042805
