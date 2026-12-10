import DkLaw.Basic
import DkLaw.D.A20190121729

namespace DkLaw.C.B20190075905
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20190121729", "69", 0⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

end DkLaw.C.B20190075905
