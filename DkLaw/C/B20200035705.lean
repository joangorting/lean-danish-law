import DkLaw.Basic
import DkLaw.D.A20250053629

namespace DkLaw.C.B20200035705
open DkLaw

def extRefs_A20250053629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250053629", "2", 0⟩]
def expectedExtFaults_A20250053629_0 : List ParaFault := []
theorem ext_verified_A20250053629_0 : checkExtParaRefsTo DkLaw.D.A20250053629.law extRefs_A20250053629_0 = expectedExtFaults_A20250053629_0 := by decide +kernel

end DkLaw.C.B20200035705
