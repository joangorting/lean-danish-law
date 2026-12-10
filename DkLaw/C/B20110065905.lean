import DkLaw.Basic
import DkLaw.D.A20240113329

namespace DkLaw.C.B20110065905
open DkLaw

def extRefs_A20240113329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240113329", "11", 1⟩]
def expectedExtFaults_A20240113329_0 : List ParaFault := []
theorem ext_verified_A20240113329_0 : checkExtParaRefsTo DkLaw.D.A20240113329.law extRefs_A20240113329_0 = expectedExtFaults_A20240113329_0 := by decide +kernel

end DkLaw.C.B20110065905
