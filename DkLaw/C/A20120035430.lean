import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.A20120035430
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 24, stk. 2", "A20250129829", "834", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20120035430
