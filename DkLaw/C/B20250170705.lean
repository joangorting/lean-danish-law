import DkLaw.Basic
import DkLaw.D.A20260005629

namespace DkLaw.C.B20250170705
open DkLaw

def extRefs_A20260005629_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260005629", "134", 3⟩, ⟨"§ 1, stk. 5", "A20260005629", "134", 4⟩, ⟨"§ 2, stk. 2", "A20260005629", "137", 5⟩, ⟨"§ 2, stk. 3", "A20260005629", "137", 6⟩]
def expectedExtFaults_A20260005629_0 : List ParaFault := []
theorem ext_verified_A20260005629_0 : checkExtParaRefsTo DkLaw.D.A20260005629.law extRefs_A20260005629_0 = expectedExtFaults_A20260005629_0 := by decide +kernel

end DkLaw.C.B20250170705
