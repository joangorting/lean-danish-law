import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260098905
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "118 d", 1⟩, ⟨"§ 1, stk. 2", "A20260089629", "118 d", 1⟩, ⟨"§ 1, stk. 5", "A20260089629", "118 d", 1⟩, ⟨"§ 1, stk. 6", "A20260089629", "118 d", 1⟩, ⟨"§ 2", "A20260089629", "118 d", 1⟩, ⟨"§ 2", "A20260089629", "205 e", 0⟩, ⟨"§ 3, stk. 1", "A20260089629", "118 d", 1⟩, ⟨"§ 3, stk. 2", "A20260089629", "118 d", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "118 d", 4⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260098905
