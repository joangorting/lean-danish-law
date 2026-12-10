import DkLaw.Basic
import DkLaw.D.A20240114929

namespace DkLaw.C.B20250106205
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 1", "A20240114929", "56 c", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "56 d", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.B20250106205
