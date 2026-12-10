import DkLaw.Basic
import DkLaw.D.A20050053730

namespace DkLaw.C.B20050065605
open DkLaw

def extRefs_A20050053730_0 : List ExtParaRef := [⟨"§ 1", "A20050053730", "1", 3⟩]
def expectedExtFaults_A20050053730_0 : List ParaFault := []
theorem ext_verified_A20050053730_0 : checkExtParaRefsTo DkLaw.D.A20050053730.law extRefs_A20050053730_0 = expectedExtFaults_A20050053730_0 := by decide +kernel

end DkLaw.C.B20050065605
