import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.A20140063230
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260087029", "20", 3⟩, ⟨"§ 1, stk. 4", "A20260087029", "47", 3⟩, ⟨"§ 1, stk. 4", "A20260087029", "47", 2⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.A20140063230
