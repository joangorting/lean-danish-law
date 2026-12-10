import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20230120205
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1", "A20260020729", "61 a", 3⟩, ⟨"§ 2, stk. 2", "A20260020729", "61 a", 1⟩, ⟨"§ 2, stk. 2", "A20260020729", "61 a", 2⟩, ⟨"§ 2, stk. 2", "A20260020729", "61 a", 4⟩, ⟨"§ 2, stk. 2", "A20260020729", "61 b", 0⟩, ⟨"§ 3, stk. 2", "A20260020729", "61 a", 1⟩, ⟨"§ 3, stk. 2", "A20260020729", "61 a", 2⟩, ⟨"§ 3, stk. 2", "A20260020729", "61 a", 4⟩, ⟨"§ 3, stk. 2", "A20260020729", "61 b", 0⟩, ⟨"§ 4, stk. 2", "A20260020729", "61 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260020729", "64", 1⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20230120205
