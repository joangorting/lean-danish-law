import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20240172705
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 18", "A20260054429", "6 b", 1⟩, ⟨"§ 18", "A20260054429", "6 b", 4⟩, ⟨"§ 18", "A20260054429", "6 b", 5⟩, ⟨"§ 18", "A20260054429", "6 b", 8⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "28", 2⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"§ 18", "A20260054429 § 6 b, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20240172705
