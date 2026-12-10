import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260022105
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260089629", "42 a", 0⟩, ⟨"§ 4, stk. 2", "A20260089629", "42 a", 5⟩, ⟨"§ 4, stk. 2", "A20260089629", "42 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "42 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "73 d", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "193 b", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260022105
