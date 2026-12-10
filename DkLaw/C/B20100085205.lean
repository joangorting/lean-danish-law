import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.B20100085205
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240092729", "86", 0⟩, ⟨"§ 3, stk. 2", "A20240092729", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "60 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240092729", "60 a", 3⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20100085205
