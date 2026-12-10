import DkLaw.Basic
import DkLaw.D.A20250150029

namespace DkLaw.C.B20050128805
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250150029", "9 e", 2⟩, ⟨"§ 4", "A20250150029", "9 a", 0⟩, ⟨"§ 6", "A20250150029", "9", 1⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20050128805
