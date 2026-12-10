import DkLaw.Basic
import DkLaw.D.A20140033329

namespace DkLaw.C.B19640027405
open DkLaw

def extRefs_A20140033329_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20140033329", "11", 0⟩]
def expectedExtFaults_A20140033329_0 : List ParaFault := []
theorem ext_verified_A20140033329_0 : checkExtParaRefsTo DkLaw.D.A20140033329.law extRefs_A20140033329_0 = expectedExtFaults_A20140033329_0 := by decide +kernel

end DkLaw.C.B19640027405
