import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250180405
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260089629", "18", 0⟩, ⟨"§ 4, stk. 2", "A20260089629", "139 a", 0⟩, ⟨"§ 4, stk. 4", "A20260089629", "139 b", 0⟩, ⟨"§ 7, stk. 1", "A20260089629", "139 a", 0⟩, ⟨"§ 7, stk. 1", "A20260089629", "139 b", 0⟩, ⟨"§ 7, stk. 3", "A20260089629", "140", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "84", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "140", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "140", 6⟩, ⟨"Indledning (hjemmel)", "A20260089629", "140", 7⟩, ⟨"Indledning (hjemmel)", "A20260089629", "140", 8⟩, ⟨"Indledning (hjemmel)", "A20260089629", "140", 9⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := [⟨"§ 4, stk. 2", "A20260089629 § 139 a", "missing_para"⟩, ⟨"§ 4, stk. 4", "A20260089629 § 139 b", "missing_para"⟩, ⟨"§ 7, stk. 1", "A20260089629 § 139 a", "missing_para"⟩, ⟨"§ 7, stk. 1", "A20260089629 § 139 b", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20260089629 § 140, stk. 8", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260089629 § 140, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250180405
