import DkLaw.Basic
import DkLaw.D.A20200005329

namespace DkLaw.C.B20260082705
open DkLaw

def extRefs_A20200005329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200005329", "21", 3⟩]
def expectedExtFaults_A20200005329_0 : List ParaFault := []
theorem ext_verified_A20200005329_0 : checkExtParaRefsTo DkLaw.D.A20200005329.law extRefs_A20200005329_0 = expectedExtFaults_A20200005329_0 := by decide +kernel

end DkLaw.C.B20260082705
