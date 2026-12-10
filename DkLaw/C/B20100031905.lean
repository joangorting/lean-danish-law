import DkLaw.Basic
import DkLaw.D.A20250026529

namespace DkLaw.C.B20100031905
open DkLaw

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 1, stk. 2", "A20250026529", "16", 0⟩, ⟨"§ 1, stk. 3", "A20250026529", "32", 0⟩, ⟨"§ 1, stk. 4", "A20250026529", "34", 0⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

end DkLaw.C.B20100031905
