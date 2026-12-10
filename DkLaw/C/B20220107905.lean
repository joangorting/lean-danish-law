import DkLaw.Basic
import DkLaw.D.A20250011629

namespace DkLaw.C.B20220107905
open DkLaw

def extRefs_A20250011629_0 : List ExtParaRef := [⟨"§ 1", "A20250011629", "176", 2⟩, ⟨"§ 1", "A20250011629", "6", 0⟩, ⟨"§ 2", "A20250011629", "176", 2⟩, ⟨"§ 3", "A20250011629", "176", 2⟩, ⟨"§ 4", "A20250011629", "176", 2⟩, ⟨"Indledning (hjemmel)", "A20250011629", "176", 4⟩]
def expectedExtFaults_A20250011629_0 : List ParaFault := []
theorem ext_verified_A20250011629_0 : checkExtParaRefsTo DkLaw.D.A20250011629.law extRefs_A20250011629_0 = expectedExtFaults_A20250011629_0 := by decide +kernel

end DkLaw.C.B20220107905
