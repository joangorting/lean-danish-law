import DkLaw.Basic
import DkLaw.D.A20250108029

namespace DkLaw.C.B20010105505
open DkLaw

def extRefs_A20250108029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250108029", "15", 1⟩, ⟨"§ 1, stk. 2", "A20250108029", "15", 1⟩]
def expectedExtFaults_A20250108029_0 : List ParaFault := []
theorem ext_verified_A20250108029_0 : checkExtParaRefsTo DkLaw.D.A20250108029.law extRefs_A20250108029_0 = expectedExtFaults_A20250108029_0 := by decide +kernel

end DkLaw.C.B20010105505
