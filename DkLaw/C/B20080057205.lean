import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20080057205
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 1", "A20240014729", "47 c", 0⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20080057205
