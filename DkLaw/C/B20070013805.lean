import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20070013805
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2", "A20250129829", "47 a", 0⟩, ⟨"§ 2", "A20250129829", "47 d", 0⟩, ⟨"§ 7, stk. 1", "A20250129829", "47 a", 1⟩, ⟨"§ 8, stk. 1", "A20250129829", "47 a", 1⟩, ⟨"§ 8, stk. 2", "A20250129829", "47 a", 2⟩, ⟨"§ 8, stk. 3", "A20250129829", "47 b", 3⟩, ⟨"§ 8, stk. 3", "A20250129829", "47 d", 3⟩, ⟨"§ 8, stk. 4", "A20250129829", "47 c", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20070013805
