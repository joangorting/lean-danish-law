import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.A20250120029
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 38 c, stk. 1", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20250120029
