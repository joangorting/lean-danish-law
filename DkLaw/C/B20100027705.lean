import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20100027705
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260054429", "85 a", 2⟩, ⟨"§ 3, stk. 3", "A20260054429", "58", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "9 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "9 b", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "28", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "65", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "85 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260054429 § 9 b", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20260054429 § 9 b", "repealed_para"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20100027705
