import DkLaw.Basic
import DkLaw.D.A20170051129

namespace DkLaw.C.B20180079605
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170051129", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20170051129", "26", 2⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.B20180079605
