import DkLaw.Basic
import DkLaw.D.A20250103829

namespace DkLaw.C.B20140009905
open DkLaw

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250103829", "16", 1⟩, ⟨"§ 1, stk. 1", "A20250103829", "92", 0⟩, ⟨"§ 1, stk. 2", "A20250103829", "16 a", 1⟩, ⟨"§ 2", "A20250103829", "16 a", 1⟩, ⟨"§ 3", "A20250103829", "16", 1⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

end DkLaw.C.B20140009905
