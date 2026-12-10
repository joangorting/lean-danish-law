import DkLaw.Basic
import DkLaw.D.A20240005329

namespace DkLaw.C.B19880066505
open DkLaw

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240005329", "17", 0⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := []
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

end DkLaw.C.B19880066505
