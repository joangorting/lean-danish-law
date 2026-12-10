import DkLaw.Basic
import DkLaw.D.A20250011629

namespace DkLaw.C.B20190083705
open DkLaw

def extRefs_A20250011629_0 : List ExtParaRef := [⟨"§ 4", "A20250011629", "198", 0⟩]
def expectedExtFaults_A20250011629_0 : List ParaFault := []
theorem ext_verified_A20250011629_0 : checkExtParaRefsTo DkLaw.D.A20250011629.law extRefs_A20250011629_0 = expectedExtFaults_A20250011629_0 := by decide +kernel

end DkLaw.C.B20190083705
