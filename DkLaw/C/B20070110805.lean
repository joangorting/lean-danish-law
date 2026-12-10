import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20070110805
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "741 a", 0⟩, ⟨"§ 1, stk. 1", "A20250129829", "741 b", 0⟩, ⟨"§ 2, stk. 3", "A20250129829", "741 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "741 e", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20070110805
