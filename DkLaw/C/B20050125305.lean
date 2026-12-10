import DkLaw.Basic
import DkLaw.D.A20050029530

namespace DkLaw.C.B20050125305
open DkLaw

def extRefs_A20050029530_0 : List ExtParaRef := [⟨"§ 3", "A20050029530", "6", 0⟩, ⟨"§ 6", "A20050029530", "9", 0⟩]
def expectedExtFaults_A20050029530_0 : List ParaFault := []
theorem ext_verified_A20050029530_0 : checkExtParaRefsTo DkLaw.D.A20050029530.law extRefs_A20050029530_0 = expectedExtFaults_A20050029530_0 := by decide +kernel

end DkLaw.C.B20050125305
