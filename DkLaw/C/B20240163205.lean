import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20240163205
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "124 c", 1⟩, ⟨"Indledning (hjemmel)", "A20250129829", "143", 8⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20240163205
