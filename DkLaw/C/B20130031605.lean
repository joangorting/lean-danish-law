import DkLaw.Basic
import DkLaw.D.A20200011629

namespace DkLaw.C.B20130031605
open DkLaw

def extRefs_A20200011629_0 : List ExtParaRef := [⟨"§ 2", "A20200011629", "14", 1⟩, ⟨"§ 2", "A20200011629", "16", 1⟩, ⟨"§ 2", "A20200011629", "22", 2⟩, ⟨"§ 4, stk. 1", "A20200011629", "27", 1⟩, ⟨"§ 4, stk. 1", "A20200011629", "28", 1⟩, ⟨"§ 5, stk. 1", "A20200011629", "40", 1⟩, ⟨"§ 5, stk. 2", "A20200011629", "40", 0⟩, ⟨"Indledning (hjemmel)", "A20200011629", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20200011629", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20200011629", "43", 4⟩]
def expectedExtFaults_A20200011629_0 : List ParaFault := []
theorem ext_verified_A20200011629_0 : checkExtParaRefsTo DkLaw.D.A20200011629.law extRefs_A20200011629_0 = expectedExtFaults_A20200011629_0 := by decide +kernel

end DkLaw.C.B20130031605
