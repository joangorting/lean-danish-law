import DkLaw.Basic
import DkLaw.D.A20260005629
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260098805
open DkLaw

def extRefs_A20260005629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260005629", "5", 2⟩, ⟨"§ 2", "A20260005629", "5", 2⟩, ⟨"§ 3, stk. 1", "A20260005629", "5", 3⟩, ⟨"§ 3, stk. 4", "A20260005629", "5", 3⟩, ⟨"§ 3, stk. 5", "A20260005629", "5", 2⟩, ⟨"§ 3, stk. 5", "A20260005629", "5", 3⟩, ⟨"§ 3, stk. 6", "A20260005629", "5", 3⟩, ⟨"§ 3, stk. 7", "A20260005629", "5", 3⟩, ⟨"§ 4, stk. 1", "A20260005629", "5", 3⟩, ⟨"§ 4, stk. 1", "A20260005629", "5", 4⟩, ⟨"§ 5, stk. 1", "A20260005629", "5", 2⟩, ⟨"§ 5, stk. 1", "A20260005629", "5", 3⟩, ⟨"§ 5, stk. 2", "A20260005629", "5", 2⟩, ⟨"§ 5, stk. 2", "A20260005629", "5", 3⟩, ⟨"§ 5, stk. 3", "A20260005629", "5", 2⟩, ⟨"§ 5, stk. 3", "A20260005629", "5", 3⟩, ⟨"§ 7", "A20260005629", "5", 2⟩, ⟨"§ 7", "A20260005629", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20260005629", "5", 6⟩, ⟨"Indledning (hjemmel)", "A20260005629", "5", 7⟩, ⟨"Indledning (hjemmel)", "A20260005629", "5", 8⟩, ⟨"Indledning (hjemmel)", "A20260005629", "5", 9⟩, ⟨"Indledning (hjemmel)", "A20260005629", "5", 10⟩]
def expectedExtFaults_A20260005629_0 : List ParaFault := []
theorem ext_verified_A20260005629_0 : checkExtParaRefsTo DkLaw.D.A20260005629.law extRefs_A20260005629_0 = expectedExtFaults_A20260005629_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2", "A20260089629", "205 e", 2⟩, ⟨"§ 2", "A20260089629", "205 e", 3⟩, ⟨"§ 3, stk. 4", "A20260089629", "118 d", 1⟩, ⟨"§ 3, stk. 5", "A20260089629", "118 d", 1⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260098805
