import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.A20240144530
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20260095329", "9 j", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.A20240144530
