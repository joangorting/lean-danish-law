import DkLaw.Basic
import DkLaw.D.A20250032129

namespace DkLaw.C.B20180063105
open DkLaw

def extRefs_A20250032129_0 : List ExtParaRef := [⟨"§ 2", "A20250032129", "125", 0⟩]
def expectedExtFaults_A20250032129_0 : List ParaFault := []
theorem ext_verified_A20250032129_0 : checkExtParaRefsTo DkLaw.D.A20250032129.law extRefs_A20250032129_0 = expectedExtFaults_A20250032129_0 := by decide +kernel

end DkLaw.C.B20180063105
