import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260099705
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260089629", "233 b", 1⟩, ⟨"§ 2, stk. 3", "A20260089629", "233 b", 3⟩, ⟨"§ 4, stk. 1", "A20260089629", "233 f", 0⟩, ⟨"§ 4, stk. 2", "A20260089629", "233 b", 1⟩, ⟨"§ 11, stk. 1", "A20260089629", "233 c", 5⟩, ⟨"§ 11, stk. 2", "A20260089629", "276 b", 1⟩, ⟨"§ 17, stk. 2", "A20260089629", "233 c", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "233 b", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "233 b", 6⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20260089629 § 233 b", "missing_para"⟩, ⟨"§ 2, stk. 3", "A20260089629 § 233 b", "missing_para"⟩, ⟨"§ 4, stk. 1", "A20260089629 § 233 f", "missing_para"⟩, ⟨"§ 4, stk. 2", "A20260089629 § 233 b", "missing_para"⟩, ⟨"§ 11, stk. 1", "A20260089629 § 233 c", "missing_para"⟩, ⟨"§ 11, stk. 2", "A20260089629 § 276 b", "missing_para"⟩, ⟨"§ 17, stk. 2", "A20260089629 § 233 c", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20260089629 § 233 b", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20260089629 § 233 b", "missing_para"⟩]
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260099705
