import DkLaw.Basic
import DkLaw.D.A20250020629

namespace DkLaw.C.B20240038305
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 18, stk. 8", "A20250020629", "32", 3⟩, ⟨"§ 26, stk. 2", "A20250020629", "1", 3⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20240038305
