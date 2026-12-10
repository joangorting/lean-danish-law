import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B19790015405
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260084229", "35", 1⟩, ⟨"§ 3", "A20260084229", "50", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B19790015405
