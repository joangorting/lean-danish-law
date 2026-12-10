import DkLaw.Basic
import DkLaw.D.A20200011629

namespace DkLaw.C.B19890024105
open DkLaw

def extRefs_A20200011629_0 : List ExtParaRef := [⟨"§ 1", "A20200011629", "13", 3⟩, ⟨"§ 2", "A20200011629", "16", 3⟩]
def expectedExtFaults_A20200011629_0 : List ParaFault := [⟨"§ 1", "A20200011629 § 13", "repealed_para"⟩, ⟨"§ 2", "A20200011629 § 16, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20200011629_0 : checkExtParaRefsTo DkLaw.D.A20200011629.law extRefs_A20200011629_0 = expectedExtFaults_A20200011629_0 := by decide +kernel

end DkLaw.C.B19890024105
