import DkLaw.Basic
import DkLaw.D.A20240124329

namespace DkLaw.C.B20130155605
open DkLaw

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240124329", "48", 1⟩, ⟨"§ 3, stk. 1", "A20240124329", "48", 1⟩, ⟨"Indledning (hjemmel)", "A20240124329", "48", 3⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

end DkLaw.C.B20130155605
