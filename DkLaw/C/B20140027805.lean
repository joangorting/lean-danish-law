import DkLaw.Basic
import DkLaw.D.A20250053629

namespace DkLaw.C.B20140027805
open DkLaw

def extRefs_A20250053629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250053629", "3", 0⟩]
def expectedExtFaults_A20250053629_0 : List ParaFault := []
theorem ext_verified_A20250053629_0 : checkExtParaRefsTo DkLaw.D.A20250053629.law extRefs_A20250053629_0 = expectedExtFaults_A20250053629_0 := by decide +kernel

end DkLaw.C.B20140027805
