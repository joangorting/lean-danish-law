import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20180135405
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260020729", "61 a", 4⟩, ⟨"§ 1, stk. 2", "A20260020729", "168 a", 0⟩, ⟨"§ 1, stk. 2", "A20260020729", "168 b", 0⟩, ⟨"§ 1, stk. 2", "A20260020729", "168 c", 0⟩, ⟨"§ 2", "A20260020729", "168 a", 1⟩, ⟨"§ 2", "A20260020729", "168 b", 1⟩, ⟨"§ 4, stk. 1", "A20260020729", "61 a", 6⟩, ⟨"§ 5, stk. 5", "A20260020729", "61 a", 6⟩, ⟨"§ 8", "A20260020729", "61 a", 6⟩, ⟨"§ 9, stk. 3", "A20260020729", "61 a", 6⟩, ⟨"§ 10, stk. 1", "A20260020729", "168 b", 1⟩, ⟨"§ 10, stk. 2", "A20260020729", "61 a", 6⟩, ⟨"§ 15, stk. 3", "A20260020729", "168 b", 2⟩, ⟨"§ 15, stk. 3", "A20260020729", "168 b", 3⟩, ⟨"§ 22", "A20260020729", "168 c", 2⟩, ⟨"§ 23", "A20260020729", "168 c", 3⟩, ⟨"Indledning (hjemmel)", "A20260020729", "169", 2⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := [⟨"§ 4, stk. 1", "A20260020729 § 61 a, stk. 6", "stk_out_of_range"⟩, ⟨"§ 5, stk. 5", "A20260020729 § 61 a, stk. 6", "stk_out_of_range"⟩, ⟨"§ 8", "A20260020729 § 61 a, stk. 6", "stk_out_of_range"⟩, ⟨"§ 9, stk. 3", "A20260020729 § 61 a, stk. 6", "stk_out_of_range"⟩, ⟨"§ 10, stk. 2", "A20260020729 § 61 a, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20180135405
