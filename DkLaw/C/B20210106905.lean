import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20210106905
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "A20260054429", "6", 1⟩, ⟨"§ 15, stk. 3", "A20260054429", "73 a", 0⟩, ⟨"§ 16", "A20260054429", "73 a", 0⟩, ⟨"§ 17, stk. 1", "A20260054429", "6 b", 1⟩, ⟨"§ 17, stk. 1", "A20260054429", "6 b", 4⟩, ⟨"§ 17, stk. 1", "A20260054429", "6 b", 5⟩, ⟨"§ 17, stk. 1", "A20260054429", "6 b", 8⟩, ⟨"§ 17, stk. 2", "A20260054429", "6 b", 1⟩, ⟨"§ 17, stk. 2", "A20260054429", "6 b", 4⟩, ⟨"§ 17, stk. 2", "A20260054429", "6 b", 5⟩, ⟨"§ 17, stk. 2", "A20260054429", "6 b", 8⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 b", 13⟩, ⟨"Indledning (hjemmel)", "A20260054429", "9", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"§ 17, stk. 1", "A20260054429 § 6 b, stk. 8", "stk_out_of_range"⟩, ⟨"§ 17, stk. 2", "A20260054429 § 6 b, stk. 8", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260054429 § 6 b, stk. 13", "stk_out_of_range"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20210106905
