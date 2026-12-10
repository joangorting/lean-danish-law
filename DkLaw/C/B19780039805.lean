import DkLaw.Basic
import DkLaw.D.A20200011629

namespace DkLaw.C.B19780039805
open DkLaw

def extRefs_A20200011629_0 : List ExtParaRef := [⟨"§ 1", "A20200011629", "7 a", 3⟩, ⟨"§ 2", "A20200011629", "7 a", 3⟩]
def expectedExtFaults_A20200011629_0 : List ParaFault := [⟨"§ 1", "A20200011629 § 7 a", "missing_para"⟩, ⟨"§ 2", "A20200011629 § 7 a", "missing_para"⟩]
theorem ext_verified_A20200011629_0 : checkExtParaRefsTo DkLaw.D.A20200011629.law extRefs_A20200011629_0 = expectedExtFaults_A20200011629_0 := by decide +kernel

end DkLaw.C.B19780039805
