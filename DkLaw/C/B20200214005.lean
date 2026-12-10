import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20200214005
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260020729", "151", 0⟩, ⟨"§ 2, stk. 1", "A20260020729", "151 b", 0⟩, ⟨"§ 2, stk. 1", "A20260020729", "151 a", 0⟩, ⟨"§ 12", "A20260020729", "151 a", 1⟩, ⟨"§ 12", "A20260020729", "151 b", 0⟩, ⟨"§ 19, stk. 2", "A20260020729", "25", 2⟩, ⟨"Indledning (hjemmel)", "A20260020729", "160", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20200214005
