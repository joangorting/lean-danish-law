import DkLaw.Basic
import DkLaw.D.A20170041030

namespace DkLaw.C.B20250029105
open DkLaw

def extRefs_A20170041030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170041030", "27", 3⟩]
def expectedExtFaults_A20170041030_0 : List ParaFault := []
theorem ext_verified_A20170041030_0 : checkExtParaRefsTo DkLaw.D.A20170041030.law extRefs_A20170041030_0 = expectedExtFaults_A20170041030_0 := by decide +kernel

end DkLaw.C.B20250029105
