import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20160119505
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "87", 1⟩, ⟨"§ 1, stk. 1", "A20260089629", "87", 2⟩, ⟨"§ 1, stk. 1", "A20260089629", "87", 3⟩, ⟨"§ 1, stk. 1", "A20260089629", "82 a", 0⟩, ⟨"§ 12", "A20260089629", "87", 1⟩, ⟨"§ 12", "A20260089629", "87", 2⟩, ⟨"§ 12", "A20260089629", "87", 3⟩, ⟨"§ 12", "A20260089629", "82 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "87", 6⟩, ⟨"Indledning (hjemmel)", "A20260089629", "87 i", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "193", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "195", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "196", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20160119505
