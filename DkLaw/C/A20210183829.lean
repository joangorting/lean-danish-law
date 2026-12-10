import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.A20210183829
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260089629", "79", 2⟩, ⟨"§ 6, stk. 1", "A20260089629", "213 c", 1⟩, ⟨"§ 6, stk. 1", "A20260089629", "213 e", 1⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.A20210183829
