import DkLaw.Basic
import DkLaw.D.A20260036629

namespace DkLaw.C.B20060136005
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 1", "A20260036629", "34", 0⟩, ⟨"§ 4, stk. 1", "A20260036629", "34", 0⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

end DkLaw.C.B20060136005
