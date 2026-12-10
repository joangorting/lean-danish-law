import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260105605
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20260089629", "64 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "57 h", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "57 i", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "57 j", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "64 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "64 d", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "64 d", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "64 e", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "64 f", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260105605
