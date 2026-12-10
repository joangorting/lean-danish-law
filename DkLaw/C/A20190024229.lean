import DkLaw.Basic
import DkLaw.D.A20190024329

namespace DkLaw.C.A20190024229
open DkLaw

def extRefs_A20190024329_0 : List ExtParaRef := [⟨"§ 8, stk. 5", "A20190024329", "5", 2⟩]
def expectedExtFaults_A20190024329_0 : List ParaFault := []
theorem ext_verified_A20190024329_0 : checkExtParaRefsTo DkLaw.D.A20190024329.law extRefs_A20190024329_0 = expectedExtFaults_A20190024329_0 := by decide +kernel

end DkLaw.C.A20190024229
