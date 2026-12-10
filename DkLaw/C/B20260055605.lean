import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.B20260055605
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1", "A20260087029", "13 a", 1⟩, ⟨"§ 8", "A20260087029", "12", 1⟩, ⟨"§ 18, stk. 1", "A20260087029", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20260087029", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20260087029", "13 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260087029", "55 c", 0⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20260055605
