import DkLaw.Basic
import DkLaw.D.A20240114929

namespace DkLaw.C.B20160016005
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20240114929", "53", 3⟩, ⟨"Indledning (hjemmel)", "A20240114929", "53", 5⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.B20160016005
