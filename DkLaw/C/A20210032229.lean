import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.A20210032229
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250129829", "493", 3⟩, ⟨"§ 5, stk. 2", "A20250129829", "493", 3⟩, ⟨"§ 5, stk. 3", "A20250129829", "487", 0⟩, ⟨"§ 6, stk. 1", "A20250129829", "499", 0⟩, ⟨"§ 6, stk. 1", "A20250129829", "503", 0⟩, ⟨"§ 7, stk. 1", "A20250129829", "494", 2⟩, ⟨"§ 7, stk. 1", "A20250129829", "494", 3⟩, ⟨"§ 7, stk. 2", "A20250129829", "497", 2⟩, ⟨"§ 8, stk. 1", "A20250129829", "490", 0⟩, ⟨"§ 8, stk. 2", "A20250129829", "478", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20210032229
