import DkLaw.Basic
import DkLaw.D.A20240043529

namespace DkLaw.C.B20150143205
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 12", "A20240043529", "5", 3⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

end DkLaw.C.B20150143205
