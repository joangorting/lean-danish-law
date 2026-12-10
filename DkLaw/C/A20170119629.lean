import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.A20170119629
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20250129829", "694", 0⟩, ⟨"§ 2, stk. 3", "A20250129829", "698", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20170119629
