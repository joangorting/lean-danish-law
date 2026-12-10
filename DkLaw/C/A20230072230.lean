import DkLaw.Basic
import DkLaw.D.A20230038629

namespace DkLaw.C.A20230072230
open DkLaw

def extRefs_A20230038629_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20230038629", "6", 1⟩, ⟨"§ 3, stk. 4", "A20230038629", "7", 2⟩, ⟨"§ 3, stk. 4", "A20230038629", "7 a", 0⟩]
def expectedExtFaults_A20230038629_0 : List ParaFault := []
theorem ext_verified_A20230038629_0 : checkExtParaRefsTo DkLaw.D.A20230038629.law extRefs_A20230038629_0 = expectedExtFaults_A20230038629_0 := by decide +kernel

end DkLaw.C.A20230072230
