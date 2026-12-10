import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.B20250121205
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260095329", "40 i", 1⟩, ⟨"Indledning (hjemmel)", "A20260095329", "40 i", 7⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20250121205
