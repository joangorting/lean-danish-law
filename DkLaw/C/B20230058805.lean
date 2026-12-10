import DkLaw.Basic
import DkLaw.D.A19830056730

namespace DkLaw.C.B20230058805
open DkLaw

def extRefs_A19830056730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A19830056730", "2", 0⟩]
def expectedExtFaults_A19830056730_0 : List ParaFault := []
theorem ext_verified_A19830056730_0 : checkExtParaRefsTo DkLaw.D.A19830056730.law extRefs_A19830056730_0 = expectedExtFaults_A19830056730_0 := by decide +kernel

end DkLaw.C.B20230058805
