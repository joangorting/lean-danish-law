import DkLaw.Basic
import DkLaw.D.A20140102229

namespace DkLaw.C.B20140048105
open DkLaw

def extRefs_A20140102229_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20140102229", "3", 2⟩]
def expectedExtFaults_A20140102229_0 : List ParaFault := []
theorem ext_verified_A20140102229_0 : checkExtParaRefsTo DkLaw.D.A20140102229.law extRefs_A20140102229_0 = expectedExtFaults_A20140102229_0 := by decide +kernel

end DkLaw.C.B20140048105
