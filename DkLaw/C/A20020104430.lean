import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.A20020104430
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20260095329", "7", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.A20020104430
