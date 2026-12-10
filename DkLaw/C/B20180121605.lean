import DkLaw.Basic
import DkLaw.D.A20260097629

namespace DkLaw.C.B20180121605
open DkLaw

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260097629", "23 a", 4⟩, ⟨"§ 9, stk. 1", "A20260097629", "23 b", 1⟩, ⟨"§ 17, stk. 2", "A20260097629", "23 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260097629", "23 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260097629", "24 f", 0⟩, ⟨"Indledning (hjemmel)", "A20260097629", "32 a", 2⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260097629 § 24 f", "repealed_para"⟩]
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20180121605
