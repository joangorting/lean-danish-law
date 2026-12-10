import DkLaw.Basic
import DkLaw.D.A20220018629

namespace DkLaw.C.B20210132205
open DkLaw

def extRefs_A20220018629_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20220018629", "5", 0⟩, ⟨"§ 4, stk. 1", "A20220018629", "5 c", 0⟩]
def expectedExtFaults_A20220018629_0 : List ParaFault := []
theorem ext_verified_A20220018629_0 : checkExtParaRefsTo DkLaw.D.A20220018629.law extRefs_A20220018629_0 = expectedExtFaults_A20220018629_0 := by decide +kernel

end DkLaw.C.B20210132205
