import DkLaw.Basic
import DkLaw.D.A20250011629

namespace DkLaw.C.B20250101005
open DkLaw

def extRefs_A20250011629_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20250011629", "134 a", 0⟩, ⟨"§ 9, stk. 1", "A20250011629", "135", 0⟩, ⟨"§ 9, stk. 1", "A20250011629", "136", 0⟩]
def expectedExtFaults_A20250011629_0 : List ParaFault := []
theorem ext_verified_A20250011629_0 : checkExtParaRefsTo DkLaw.D.A20250011629.law extRefs_A20250011629_0 = expectedExtFaults_A20250011629_0 := by decide +kernel

end DkLaw.C.B20250101005
