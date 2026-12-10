import DkLaw.Basic
import DkLaw.D.A20180114329

namespace DkLaw.C.A20060024130
open DkLaw

def extRefs_A20180114329_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20180114329", "6", 0⟩]
def expectedExtFaults_A20180114329_0 : List ParaFault := []
theorem ext_verified_A20180114329_0 : checkExtParaRefsTo DkLaw.D.A20180114329.law extRefs_A20180114329_0 = expectedExtFaults_A20180114329_0 := by decide +kernel

end DkLaw.C.A20060024130
