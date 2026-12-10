import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.B20110141905
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1", "A20260095329", "29 a", 1⟩, ⟨"§ 1", "A20260095329", "40 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260095329", "58 e", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20110141905
