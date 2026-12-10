import DkLaw.Basic
import DkLaw.D.A20170012629

namespace DkLaw.C.B20250166705
open DkLaw

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170012629", "4", 0⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := []
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

end DkLaw.C.B20250166705
