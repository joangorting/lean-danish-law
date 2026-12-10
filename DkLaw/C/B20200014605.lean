import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20200014605
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260089629", "264", 0⟩, ⟨"§ 4, stk. 1", "A20260089629", "265", 0⟩, ⟨"§ 4, stk. 3", "A20260089629", "264", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "158", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "158", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20200014605
