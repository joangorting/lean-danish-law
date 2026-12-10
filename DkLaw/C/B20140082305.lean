import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20140082305
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1", "A20260054429", "5", 0⟩, ⟨"§ 2, stk. 1", "A20260054429", "76", 1⟩, ⟨"§ 2, stk. 1", "A20260054429", "69", 2⟩, ⟨"§ 2, stk. 1", "A20260054429", "74", 0⟩, ⟨"§ 2, stk. 1", "A20260054429", "20 a", 1⟩, ⟨"§ 2, stk. 1", "A20260054429", "28 b", 1⟩, ⟨"§ 3, stk. 1", "A20260054429", "70", 0⟩, ⟨"§ 4, stk. 1", "A20260054429", "34 a", 0⟩, ⟨"§ 4, stk. 1", "A20260054429", "71 a", 1⟩, ⟨"§ 4, stk. 1", "A20260054429", "71 a", 2⟩, ⟨"§ 4, stk. 2", "A20260054429", "34 a", 0⟩, ⟨"§ 4, stk. 2", "A20260054429", "72", 1⟩, ⟨"§ 4, stk. 2", "A20260054429", "72", 2⟩, ⟨"§ 4, stk. 3", "A20260054429", "76", 2⟩, ⟨"§ 5, stk. 1", "A20260054429", "76", 3⟩, ⟨"§ 6", "A20260054429", "27 c", 2⟩, ⟨"§ 6", "A20260054429", "27 c", 9⟩, ⟨"Indledning (hjemmel)", "A20260054429", "76", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"§ 3, stk. 1", "A20260054429 § 70", "repealed_para"⟩, ⟨"§ 4, stk. 2", "A20260054429 § 72, stk. 2", "stk_out_of_range"⟩, ⟨"§ 6", "A20260054429 § 27 c, stk. 9", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260054429 § 76, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20140082305
