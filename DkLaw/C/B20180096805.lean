import DkLaw.Basic
import DkLaw.D.A20250103829

namespace DkLaw.C.B20180096805
open DkLaw

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250103829", "8", 0⟩, ⟨"§ 1, stk. 2", "A20250103829", "8", 2⟩, ⟨"§ 2", "A20250103829", "8", 4⟩, ⟨"§ 4", "A20250103829", "8", 4⟩, ⟨"§ 6", "A20250103829", "8", 4⟩, ⟨"§ 8", "A20250103829", "8", 4⟩, ⟨"§ 10", "A20250103829", "8", 4⟩, ⟨"§ 12", "A20250103829", "8", 4⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

end DkLaw.C.B20180096805
