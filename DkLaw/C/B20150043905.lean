import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.B20150043905
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260087029", "19 j", 0⟩, ⟨"Indledning (hjemmel)", "A20260087029", "19 c", 5⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20150043905
