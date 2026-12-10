import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20220092205
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260089629", "5", 0⟩, ⟨"§ 11, stk. 1", "A20260089629", "213 c", 1⟩, ⟨"§ 11, stk. 1", "A20260089629", "213", 1⟩, ⟨"§ 11, stk. 1", "A20260089629", "213", 2⟩, ⟨"§ 17, stk. 1", "A20260089629", "213", 1⟩, ⟨"§ 17, stk. 2", "A20260089629", "213 c", 1⟩, ⟨"§ 17, stk. 2", "A20260089629", "213", 2⟩, ⟨"§ 19", "A20260089629", "213", 1⟩, ⟨"§ 19", "A20260089629", "213", 2⟩, ⟨"§ 22, stk. 1", "A20260089629", "213 c", 1⟩, ⟨"§ 22, stk. 1", "A20260089629", "272", 1⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20220092205
