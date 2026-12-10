import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B19880023405
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250129829", "562", 3⟩, ⟨"§ 1, stk. 2", "A20250129829", "569", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B19880023405
