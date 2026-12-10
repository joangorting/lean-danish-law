import DkLaw.Basic
import DkLaw.D.A20190121729

namespace DkLaw.C.B20150006805
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 22, stk. 2", "A20190121729", "69", 0⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

end DkLaw.C.B20150006805
