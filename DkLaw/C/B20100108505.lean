import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20100108505
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 5", "A20260054429", "26", 3⟩, ⟨"§ 5", "A20260054429", "27 c", 11⟩, ⟨"§ 5", "A20260054429", "28", 2⟩, ⟨"§ 5", "A20260054429", "31", 2⟩, ⟨"§ 5", "A20260054429", "31", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "73 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"§ 5", "A20260054429 § 27 c, stk. 11", "stk_out_of_range"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20100108505
