import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.B20040134105
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260087029", "26", 1⟩, ⟨"§ 1, stk. 1", "A20260087029", "26", 2⟩, ⟨"§ 1, stk. 1", "A20260087029", "26", 3⟩, ⟨"§ 1, stk. 1", "A20260087029", "26", 4⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20040134105
