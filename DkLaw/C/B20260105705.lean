import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260105705
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260089629", "5", 0⟩, ⟨"§ 17, stk. 1", "A20260089629", "213 c", 1⟩, ⟨"§ 17, stk. 1", "A20260089629", "213", 1⟩, ⟨"§ 17, stk. 1", "A20260089629", "213", 2⟩, ⟨"§ 24, stk. 1", "A20260089629", "213", 1⟩, ⟨"§ 24, stk. 2", "A20260089629", "213 c", 1⟩, ⟨"§ 24, stk. 2", "A20260089629", "213", 2⟩, ⟨"§ 26", "A20260089629", "213", 1⟩, ⟨"§ 26", "A20260089629", "213", 2⟩, ⟨"§ 29, stk. 1", "A20260089629", "213 c", 1⟩, ⟨"§ 29, stk. 1", "A20260089629", "272", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "213 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "213 c", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "213 c", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "213 d", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "213 d", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "213 e", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "272", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260105705
