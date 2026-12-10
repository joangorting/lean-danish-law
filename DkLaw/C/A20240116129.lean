import DkLaw.Basic
import DkLaw.D.A20240116629

namespace DkLaw.C.A20240116129
open DkLaw

def extRefs_A20240116629_0 : List ExtParaRef := [⟨"§ 2", "A20240116629", "2", 0⟩]
def expectedExtFaults_A20240116629_0 : List ParaFault := []
theorem ext_verified_A20240116629_0 : checkExtParaRefsTo DkLaw.D.A20240116629.law extRefs_A20240116629_0 = expectedExtFaults_A20240116629_0 := by decide +kernel

end DkLaw.C.A20240116129
