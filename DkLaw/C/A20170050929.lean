import DkLaw.Basic
import DkLaw.D.A20170051129

namespace DkLaw.C.A20170050929
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 1", "A20170051129", "45", 0⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.A20170050929
