import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.A20140055130
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20250129829", "225 a", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20140055130
