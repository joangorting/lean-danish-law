import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20250061005
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260020729", "94 a", 0⟩, ⟨"§ 1, stk. 2", "A20260020729", "91", 11⟩, ⟨"§ 1, stk. 2", "A20260020729", "91", 15⟩, ⟨"§ 1, stk. 2", "A20260020729", "98 a", 5⟩, ⟨"§ 1, stk. 2", "A20260020729", "179", 7⟩, ⟨"Indledning (hjemmel)", "A20260020729", "102", 1⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20250061005
