import DkLaw.Basic
import DkLaw.D.A20170041030

namespace DkLaw.C.A20180170630
open DkLaw

def extRefs_A20170041030_0 : List ExtParaRef := [⟨"§ 25, stk. 1", "A20170041030", "30", 0⟩, ⟨"§ 26, stk. 1", "A20170041030", "31", 0⟩]
def expectedExtFaults_A20170041030_0 : List ParaFault := []
theorem ext_verified_A20170041030_0 : checkExtParaRefsTo DkLaw.D.A20170041030.law extRefs_A20170041030_0 = expectedExtFaults_A20170041030_0 := by decide +kernel

end DkLaw.C.A20180170630
