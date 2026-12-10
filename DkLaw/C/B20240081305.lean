import DkLaw.Basic
import DkLaw.D.A20240061530

namespace DkLaw.C.B20240081305
open DkLaw

def extRefs_A20240061530_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20240061530", "5", 3⟩]
def expectedExtFaults_A20240061530_0 : List ParaFault := []
theorem ext_verified_A20240061530_0 : checkExtParaRefsTo DkLaw.D.A20240061530.law extRefs_A20240061530_0 = expectedExtFaults_A20240061530_0 := by decide +kernel

end DkLaw.C.B20240081305
