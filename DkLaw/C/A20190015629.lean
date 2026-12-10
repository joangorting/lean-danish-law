import DkLaw.Basic
import DkLaw.D.A20050030330

namespace DkLaw.C.A20190015629
open DkLaw

def extRefs_A20050030330_0 : List ExtParaRef := [⟨"§ 5 a, stk. 6", "A20050030330", "3", 0⟩]
def expectedExtFaults_A20050030330_0 : List ParaFault := []
theorem ext_verified_A20050030330_0 : checkExtParaRefsTo DkLaw.D.A20050030330.law extRefs_A20050030330_0 = expectedExtFaults_A20050030330_0 := by decide +kernel

end DkLaw.C.A20190015629
