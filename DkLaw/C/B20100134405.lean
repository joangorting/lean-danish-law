import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260089629

namespace DkLaw.C.B20100134405
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20260064129", "153", 0⟩, ⟨"§ 8, stk. 3", "A20260064129", "154", 0⟩, ⟨"§ 17, stk. 3", "A20260064129", "49 a", 0⟩, ⟨"§ 18", "A20260064129", "32", 0⟩, ⟨"§ 18", "A20260064129", "36", 0⟩, ⟨"§ 21, stk. 3", "A20260064129", "32", 0⟩, ⟨"§ 21, stk. 3", "A20260064129", "36", 0⟩, ⟨"§ 21, stk. 3", "A20260064129", "67", 0⟩, ⟨"§ 21, stk. 3", "A20260064129", "66", 0⟩, ⟨"§ 24, stk. 3", "A20260064129", "66", 0⟩, ⟨"§ 24, stk. 4", "A20260064129", "67", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 8, stk. 3", "A20260064129 § 153", "repealed_para"⟩, ⟨"§ 8, stk. 3", "A20260064129 § 154", "repealed_para"⟩, ⟨"§ 17, stk. 3", "A20260064129 § 49 a", "missing_para"⟩, ⟨"§ 18", "A20260064129 § 32", "missing_para"⟩, ⟨"§ 18", "A20260064129 § 36", "missing_para"⟩, ⟨"§ 21, stk. 3", "A20260064129 § 32", "missing_para"⟩, ⟨"§ 21, stk. 3", "A20260064129 § 36", "missing_para"⟩, ⟨"§ 21, stk. 3", "A20260064129 § 67", "missing_para"⟩, ⟨"§ 21, stk. 3", "A20260064129 § 66", "missing_para"⟩, ⟨"§ 24, stk. 3", "A20260064129 § 66", "missing_para"⟩, ⟨"§ 24, stk. 4", "A20260064129 § 67", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 20", "A20260089629", "203", 0⟩, ⟨"§ 20", "A20260089629", "204", 0⟩, ⟨"§ 20", "A20260089629", "205", 0⟩, ⟨"§ 20", "A20260089629", "206", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "63", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "126", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "264", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "265", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := [⟨"§ 20", "A20260089629 § 205", "repealed_para"⟩]
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20100134405
