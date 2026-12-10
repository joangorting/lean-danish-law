import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250158805
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2", "A20260089629", "148", 0⟩, ⟨"§ 3, stk. 3", "A20260089629", "148", 0⟩, ⟨"§ 8, stk. 1", "A20260089629", "148", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250158805
