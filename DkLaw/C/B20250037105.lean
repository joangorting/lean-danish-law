import DkLaw.Basic
import DkLaw.D.A20250103829

namespace DkLaw.C.B20250037105
open DkLaw

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250103829", "19 b", 1⟩, ⟨"§ 1, stk. 1", "A20250103829", "19 b", 2⟩, ⟨"§ 10, stk. 1", "A20250103829", "4", 2⟩, ⟨"§ 10, stk. 2", "A20250103829", "4", 2⟩, ⟨"§ 10, stk. 5", "A20250103829", "4", 2⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

end DkLaw.C.B20250037105
