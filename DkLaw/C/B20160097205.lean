import DkLaw.Basic
import DkLaw.D.A20190133429

namespace DkLaw.C.B20160097205
open DkLaw

def extRefs_A20190133429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190133429", "3 b", 2⟩]
def expectedExtFaults_A20190133429_0 : List ParaFault := []
theorem ext_verified_A20190133429_0 : checkExtParaRefsTo DkLaw.D.A20190133429.law extRefs_A20190133429_0 = expectedExtFaults_A20190133429_0 := by decide +kernel

end DkLaw.C.B20160097205
