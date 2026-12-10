import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B19780046705
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250129829", "752", 1⟩, ⟨"§ 2, stk. 1", "A20250129829", "732", 2⟩, ⟨"§ 4, stk. 2", "A20250129829", "733", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B19780046705
