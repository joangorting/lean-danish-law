import DkLaw.Basic
import DkLaw.D.A20260005629

namespace DkLaw.C.B20250170605
open DkLaw

def extRefs_A20260005629_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260005629", "127", 2⟩, ⟨"§ 1, stk. 5", "A20260005629", "127", 3⟩, ⟨"§ 2, stk. 3", "A20260005629", "130", 4⟩]
def expectedExtFaults_A20260005629_0 : List ParaFault := []
theorem ext_verified_A20260005629_0 : checkExtParaRefsTo DkLaw.D.A20260005629.law extRefs_A20260005629_0 = expectedExtFaults_A20260005629_0 := by decide +kernel

end DkLaw.C.B20250170605
