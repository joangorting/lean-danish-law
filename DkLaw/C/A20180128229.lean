import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.A20180128229
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 8 c, stk. 2", "A20250129829", "480", 0⟩, ⟨"§ 8 c, stk. 2", "A20250129829", "526", 0⟩, ⟨"§ 8 i, stk. 5", "A20250129829", "149", 2⟩, ⟨"§ 8 k, stk. 2", "A20250129829", "526", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20180128229
