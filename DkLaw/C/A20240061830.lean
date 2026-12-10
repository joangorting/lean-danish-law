import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.A20240061830
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20240092729", "16", 0⟩, ⟨"§ 4, stk. 1", "A20240092729", "18", 0⟩, ⟨"§ 4, stk. 2", "A20240092729", "17", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.A20240061830
