import DkLaw.Basic
import DkLaw.D.A20250153729

namespace DkLaw.C.B20250094405
open DkLaw

def extRefs_A20250153729_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20250153729", "3", 0⟩]
def expectedExtFaults_A20250153729_0 : List ParaFault := []
theorem ext_verified_A20250153729_0 : checkExtParaRefsTo DkLaw.D.A20250153729.law extRefs_A20250153729_0 = expectedExtFaults_A20250153729_0 := by decide +kernel

end DkLaw.C.B20250094405
