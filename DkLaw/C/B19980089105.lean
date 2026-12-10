import DkLaw.Basic
import DkLaw.D.A20250108029

namespace DkLaw.C.B19980089105
open DkLaw

def extRefs_A20250108029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250108029", "15", 0⟩]
def expectedExtFaults_A20250108029_0 : List ParaFault := []
theorem ext_verified_A20250108029_0 : checkExtParaRefsTo DkLaw.D.A20250108029.law extRefs_A20250108029_0 = expectedExtFaults_A20250108029_0 := by decide +kernel

end DkLaw.C.B19980089105
