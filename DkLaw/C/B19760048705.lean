import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B19760048705
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20260084229", "85", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B19760048705
