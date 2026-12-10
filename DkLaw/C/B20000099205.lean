import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20000099205
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 2", "A20240014729", "44", 0⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20000099205
