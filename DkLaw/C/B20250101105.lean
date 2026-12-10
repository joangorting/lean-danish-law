import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20250101105
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "118 b", 0⟩, ⟨"§ 1, stk. 2", "A20250129829", "118 d", 0⟩, ⟨"§ 2, stk. 1", "A20250129829", "118 c", 1⟩, ⟨"§ 2, stk. 2", "A20250129829", "118 c", 7⟩, ⟨"§ 9, stk. 1", "A20250129829", "118 b", 0⟩, ⟨"§ 9, stk. 3", "A20250129829", "118", 2⟩, ⟨"Indledning (hjemmel)", "A20250129829", "118 e", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20250101105
