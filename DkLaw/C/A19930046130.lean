import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.A19930046130
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1", "A20260087029", "3", 4⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.A19930046130
