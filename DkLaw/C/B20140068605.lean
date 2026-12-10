import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.B20140068605
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260087029", "14 b", 2⟩, ⟨"§ 5, stk. 3", "A20260087029", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20260087029", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20260087029", "26", 8⟩, ⟨"Indledning (hjemmel)", "A20260087029", "30 a", 0⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20140068605
