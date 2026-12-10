import DkLaw.Basic
import DkLaw.D.A20250020629

namespace DkLaw.C.B20240038505
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20250020629", "19", 0⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20240038505
