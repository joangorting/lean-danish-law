import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20240094105
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250129829", "325", 0⟩, ⟨"§ 5, stk. 1", "A20250129829", "325", 0⟩, ⟨"§ 9", "A20250129829", "323", 7⟩, ⟨"§ 9", "A20250129829", "324", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20240094105
