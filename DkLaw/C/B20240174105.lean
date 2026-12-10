import DkLaw.Basic
import DkLaw.D.A20260046529

namespace DkLaw.C.B20240174105
open DkLaw

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260046529", "2 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260046529", "2 k", 3⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20240174105
