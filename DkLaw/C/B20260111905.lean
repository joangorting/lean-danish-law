import DkLaw.Basic
import DkLaw.D.A20250125029
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260111905
open DkLaw

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 8", "A20250125029", "1", 0⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260089629", "138", 1⟩, ⟨"§ 2, stk. 2", "A20260089629", "118 b", 0⟩, ⟨"§ 4, stk. 4", "A20260089629", "138 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "118 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "139", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "264", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "265", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := [⟨"§ 4, stk. 4", "A20260089629 § 138 a", "missing_para"⟩]
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260111905
