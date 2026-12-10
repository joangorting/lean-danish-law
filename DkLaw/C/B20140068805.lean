import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.B20140068805
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260087029", "26", 0⟩, ⟨"§ 3, stk. 1", "A20260087029", "26", 1⟩, ⟨"§ 6, stk. 1", "A20260087029", "26", 2⟩, ⟨"Indledning (hjemmel)", "A20260087029", "26", 8⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20140068805
