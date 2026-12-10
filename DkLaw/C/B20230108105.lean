import DkLaw.Basic
import DkLaw.D.A20250045729

namespace DkLaw.C.B20230108105
open DkLaw

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"§ 1", "A20250045729", "165", 0⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

end DkLaw.C.B20230108105
