import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B19960081505
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260020729", "189", 1⟩, ⟨"§ 1, stk. 2", "A20260020729", "99", 0⟩, ⟨"§ 3, stk. 5", "A20260020729", "12", 5⟩, ⟨"§ 4", "A20260020729", "12", 5⟩, ⟨"§ 12, stk. 1", "A20260020729", "13", 0⟩, ⟨"§ 13", "A20260020729", "11", 1⟩, ⟨"§ 14", "A20260020729", "189", 1⟩, ⟨"§ 16, stk. 4", "A20260020729", "12", 5⟩, ⟨"§ 17", "A20260020729", "12", 5⟩, ⟨"§ 24, stk. 1", "A20260020729", "13", 0⟩, ⟨"§ 25, stk. 1", "A20260020729", "189", 2⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B19960081505
