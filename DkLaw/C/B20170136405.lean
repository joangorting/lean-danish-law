import DkLaw.Basic
import DkLaw.D.A20260046329

namespace DkLaw.C.B20170136405
open DkLaw

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"§ 3", "A20260046329", "121", 3⟩, ⟨"§ 4", "A20260046329", "145", 0⟩, ⟨"§ 4", "A20260046329", "146", 0⟩, ⟨"§ 4", "A20260046329", "152", 0⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

end DkLaw.C.B20170136405
