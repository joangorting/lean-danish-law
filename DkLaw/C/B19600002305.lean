import DkLaw.Basic
import DkLaw.D.A20120010729

namespace DkLaw.C.B19600002305
open DkLaw

def extRefs_A20120010729_0 : List ExtParaRef := [⟨"§ 1", "A20120010729", "1", 0⟩]
def expectedExtFaults_A20120010729_0 : List ParaFault := []
theorem ext_verified_A20120010729_0 : checkExtParaRefsTo DkLaw.D.A20120010729.law extRefs_A20120010729_0 = expectedExtFaults_A20120010729_0 := by decide +kernel

end DkLaw.C.B19600002305
