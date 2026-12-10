import DkLaw.Basic
import DkLaw.D.A20220165629

namespace DkLaw.C.A19890019030
open DkLaw

def extRefs_A20220165629_0 : List ExtParaRef := [⟨"§ 1", "A20220165629", "8", 0⟩]
def expectedExtFaults_A20220165629_0 : List ParaFault := []
theorem ext_verified_A20220165629_0 : checkExtParaRefsTo DkLaw.D.A20220165629.law extRefs_A20220165629_0 = expectedExtFaults_A20220165629_0 := by decide +kernel

end DkLaw.C.A19890019030
