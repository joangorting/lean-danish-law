import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250158605
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260089629", "148", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250158605
