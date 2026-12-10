import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20090114905
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20250129829", "351", 0⟩, ⟨"§ 8, stk. 2", "A20250129829", "360", 0⟩, ⟨"§ 8, stk. 2", "A20250129829", "9", 1⟩, ⟨"§ 9, stk. 3", "A20250129829", "351", 0⟩, ⟨"§ 9, stk. 3", "A20250129829", "360", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20090114905
