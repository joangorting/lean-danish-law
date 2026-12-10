import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20260073705
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 5", "A20260020729", "61 a", 1⟩, ⟨"§ 5", "A20260020729", "61 b", 0⟩, ⟨"§ 8, stk. 1", "A20260020729", "59", 1⟩, ⟨"§ 8, stk. 1", "A20260020729", "59", 2⟩, ⟨"Indledning (hjemmel)", "A20260020729", "98 f", 10⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20260073705
