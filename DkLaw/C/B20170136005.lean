import DkLaw.Basic
import DkLaw.D.A20260046329

namespace DkLaw.C.B20170136005
open DkLaw

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"§ 1", "A20260046329", "8", 0⟩, ⟨"§ 1", "A20260046329", "18", 1⟩, ⟨"§ 1", "A20260046329", "9", 0⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

end DkLaw.C.B20170136005
