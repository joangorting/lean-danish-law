import DkLaw.Basic
import DkLaw.D.A20250024529

namespace DkLaw.C.B20210113005
open DkLaw

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 2", "A20250024529", "1 a", 0⟩, ⟨"§ 2", "A20250024529", "7", 1⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

end DkLaw.C.B20210113005
