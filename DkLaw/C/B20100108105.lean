import DkLaw.Basic
import DkLaw.D.A20090046730

namespace DkLaw.C.B20100108105
open DkLaw

def extRefs_A20090046730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20090046730", "6", 0⟩]
def expectedExtFaults_A20090046730_0 : List ParaFault := []
theorem ext_verified_A20090046730_0 : checkExtParaRefsTo DkLaw.D.A20090046730.law extRefs_A20090046730_0 = expectedExtFaults_A20090046730_0 := by decide +kernel

end DkLaw.C.B20100108105
