import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20260073605
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20260020729", "61 a", 1⟩, ⟨"§ 7, stk. 2", "A20260020729", "61 b", 0⟩, ⟨"§ 7, stk. 2", "A20260020729", "98 d", 0⟩, ⟨"§ 7, stk. 3", "A20260020729", "115", 1⟩, ⟨"§ 8, stk. 1", "A20260020729", "61 a", 1⟩, ⟨"§ 8, stk. 1", "A20260020729", "61 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260020729", "98 e", 11⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260020729 § 98 e, stk. 11", "stk_out_of_range"⟩]
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20260073605
