import DkLaw.Basic
import DkLaw.D.A20250011629

namespace DkLaw.C.B20160157205
open DkLaw

def extRefs_A20250011629_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20250011629", "84", 0⟩, ⟨"§ 8, stk. 1", "A20250011629", "92", 0⟩, ⟨"§ 9, stk. 1", "A20250011629", "57", 4⟩, ⟨"§ 9, stk. 1", "A20250011629", "60", 4⟩, ⟨"§ 9, stk. 1", "A20250011629", "65", 2⟩, ⟨"§ 10, stk. 2", "A20250011629", "192", 0⟩, ⟨"§ 12, stk. 1", "A20250011629", "24", 0⟩, ⟨"Indledning (hjemmel)", "A20250011629", "149", 0⟩, ⟨"Indledning (hjemmel)", "A20250011629", "191", 2⟩, ⟨"Indledning (hjemmel)", "A20250011629", "194", 1⟩]
def expectedExtFaults_A20250011629_0 : List ParaFault := []
theorem ext_verified_A20250011629_0 : checkExtParaRefsTo DkLaw.D.A20250011629.law extRefs_A20250011629_0 = expectedExtFaults_A20250011629_0 := by decide +kernel

end DkLaw.C.B20160157205
