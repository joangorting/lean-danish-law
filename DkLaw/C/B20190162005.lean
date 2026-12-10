import DkLaw.Basic
import DkLaw.D.A20260036629

namespace DkLaw.C.B20190162005
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260036629", "12 a", 1⟩, ⟨"§ 1, stk. 2", "A20260036629", "12 a", 2⟩, ⟨"§ 1, stk. 3", "A20260036629", "12 a", 3⟩, ⟨"§ 1, stk. 3", "A20260036629", "12 a", 1⟩, ⟨"§ 1, stk. 3", "A20260036629", "12 a", 2⟩, ⟨"§ 1, stk. 4", "A20260036629", "12 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260036629", "12 a", 4⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260036629 § 12 a", "repealed_para"⟩, ⟨"§ 1, stk. 2", "A20260036629 § 12 a", "repealed_para"⟩, ⟨"§ 1, stk. 3", "A20260036629 § 12 a", "repealed_para"⟩, ⟨"§ 1, stk. 3", "A20260036629 § 12 a", "repealed_para"⟩, ⟨"§ 1, stk. 3", "A20260036629 § 12 a", "repealed_para"⟩, ⟨"§ 1, stk. 4", "A20260036629 § 12 a", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20260036629 § 12 a", "repealed_para"⟩]
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

end DkLaw.C.B20190162005
