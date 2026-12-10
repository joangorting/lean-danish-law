import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20100143205
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 19", "A20260043229", "72", 5⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 19", "A20260043229 § 72, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20100143205
