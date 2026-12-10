import DkLaw.Basic
import DkLaw.D.A20240057229

namespace DkLaw.C.B20050041505
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240057229", "2", 3⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20240057229 § 2, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20050041505
