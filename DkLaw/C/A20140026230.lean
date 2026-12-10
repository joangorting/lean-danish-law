import DkLaw.Basic
import DkLaw.D.A20160019329

namespace DkLaw.C.A20140026230
open DkLaw

def extRefs_A20160019329_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20160019329", "36", 0⟩]
def expectedExtFaults_A20160019329_0 : List ParaFault := []
theorem ext_verified_A20160019329_0 : checkExtParaRefsTo DkLaw.D.A20160019329.law extRefs_A20160019329_0 = expectedExtFaults_A20160019329_0 := by decide +kernel

end DkLaw.C.A20140026230
