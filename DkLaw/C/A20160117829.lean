import DkLaw.Basic
import DkLaw.D.A20240057229

namespace DkLaw.C.A20160117829
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 16, stk. 7", "A20240057229", "40 a", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.A20160117829
