import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.B20060038405
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1", "A20260095329", "42 a", 1⟩, ⟨"§ 1", "A20260095329", "42 a", 2⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20060038405
