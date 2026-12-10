import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20110077005
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1", "A20260020729", "151", 1⟩, ⟨"§ 1", "A20260020729", "151 b", 0⟩, ⟨"§ 1", "A20260020729", "151 a", 1⟩, ⟨"§ 5, stk. 2", "A20260020729", "151", 1⟩, ⟨"§ 5, stk. 2", "A20260020729", "151 b", 0⟩, ⟨"§ 5, stk. 4", "A20260020729", "151", 1⟩, ⟨"§ 5, stk. 4", "A20260020729", "151 a", 1⟩, ⟨"§ 8, stk. 3", "A20260020729", "151", 1⟩, ⟨"§ 8, stk. 4", "A20260020729", "151 b", 1⟩, ⟨"§ 8, stk. 5", "A20260020729", "151 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260020729", "160", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20110077005
