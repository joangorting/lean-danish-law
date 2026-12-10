import DkLaw.Basic
import DkLaw.D.A20240011629

namespace DkLaw.C.B20040114605
open DkLaw

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"§ 1", "A20240011629", "1", 1⟩, ⟨"§ 1", "A20240011629", "15", 2⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

end DkLaw.C.B20040114605
