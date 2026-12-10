import DkLaw.Basic
import DkLaw.D.A20250011629

namespace DkLaw.C.B20220107705
open DkLaw

def extRefs_A20250011629_0 : List ExtParaRef := [⟨"§ 3", "A20250011629", "5 a", 0⟩, ⟨"§ 4", "A20250011629", "176", 0⟩, ⟨"§ 12", "A20250011629", "134 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250011629", "176", 4⟩, ⟨"Indledning (hjemmel)", "A20250011629", "194", 2⟩]
def expectedExtFaults_A20250011629_0 : List ParaFault := []
theorem ext_verified_A20250011629_0 : checkExtParaRefsTo DkLaw.D.A20250011629.law extRefs_A20250011629_0 = expectedExtFaults_A20250011629_0 := by decide +kernel

end DkLaw.C.B20220107705
