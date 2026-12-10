import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.B20140070005
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260087029", "24", 1⟩, ⟨"§ 4", "A20260087029", "40", 2⟩, ⟨"§ 5", "A20260087029", "40", 2⟩, ⟨"Indledning (hjemmel)", "A20260087029", "24", 4⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20140070005
