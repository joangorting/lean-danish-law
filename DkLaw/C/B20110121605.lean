import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20110121605
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1", "A20260054429", "84", 9⟩, ⟨"§ 1", "A20260054429", "84 a", 4⟩, ⟨"§ 1", "A20260054429", "6", 4⟩, ⟨"§ 1", "A20260054429", "22", 3⟩, ⟨"§ 1", "A20260054429", "24", 2⟩, ⟨"§ 1", "A20260054429", "77", 2⟩, ⟨"§ 3, stk. 2", "A20260054429", "78", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 13⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"§ 1", "A20260054429 § 6, stk. 4", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260054429 § 78, stk. 13", "stk_out_of_range"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20110121605
