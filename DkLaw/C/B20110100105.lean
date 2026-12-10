import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20110100105
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1", "A20260054429", "19 b", 0⟩, ⟨"§ 2, stk. 1", "A20260054429", "19 b", 1⟩, ⟨"§ 2, stk. 2", "A20260054429", "21", 3⟩, ⟨"§ 6, stk. 1", "A20260054429", "20", 1⟩, ⟨"§ 8, stk. 1", "A20260054429", "19 b", 2⟩, ⟨"§ 10", "A20260054429", "19 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "19 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "19 d", 8⟩, ⟨"Indledning (hjemmel)", "A20260054429", "70", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "71", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 7⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"§ 1", "A20260054429 § 19 b", "repealed_para"⟩, ⟨"§ 2, stk. 1", "A20260054429 § 19 b", "repealed_para"⟩, ⟨"§ 8, stk. 1", "A20260054429 § 19 b", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20260054429 § 19 b", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20260054429 § 70", "repealed_para"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20110100105
