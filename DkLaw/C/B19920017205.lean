import DkLaw.Basic
import DkLaw.D.A20200011629

namespace DkLaw.C.B19920017205
open DkLaw

def extRefs_A20200011629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20200011629", "4", 0⟩, ⟨"§ 1, stk. 2", "A20200011629", "7", 0⟩, ⟨"§ 1, stk. 2", "A20200011629", "7 a", 0⟩, ⟨"§ 1, stk. 2", "A20200011629", "8", 0⟩]
def expectedExtFaults_A20200011629_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20200011629 § 7 a", "missing_para"⟩]
theorem ext_verified_A20200011629_0 : checkExtParaRefsTo DkLaw.D.A20200011629.law extRefs_A20200011629_0 = expectedExtFaults_A20200011629_0 := by decide +kernel

end DkLaw.C.B19920017205
