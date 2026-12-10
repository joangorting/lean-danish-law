import DkLaw.Basic
import DkLaw.D.A20230040730

namespace DkLaw.C.B20230014305
open DkLaw

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"§ 8", "A20230040730", "25", 0⟩, ⟨"§ 20", "A20230040730", "25", 0⟩, ⟨"§ 33, stk. 1", "A20230040730", "16", 1⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

end DkLaw.C.B20230014305
