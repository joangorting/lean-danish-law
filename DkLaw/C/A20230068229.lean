import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.A20230068229
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2 c, stk. 1", "A20260089629", "202 a", 0⟩, ⟨"§ 2 c, stk. 1", "A20260089629", "202 c", 0⟩, ⟨"§ 2 c, stk. 2", "A20260089629", "202 a", 0⟩, ⟨"§ 2 c, stk. 2", "A20260089629", "202 c", 0⟩, ⟨"§ 2 c, stk. 3", "A20260089629", "202 b", 0⟩, ⟨"§ 2 c, stk. 3", "A20260089629", "202 c", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.A20230068229
