import DkLaw.Basic
import DkLaw.D.A20170051129

namespace DkLaw.C.B20170094205
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 1", "A20170051129", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20170051129", "53", 5⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.B20170094205
