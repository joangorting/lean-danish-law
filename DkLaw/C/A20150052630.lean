import DkLaw.Basic
import DkLaw.D.A20240043529

namespace DkLaw.C.A20150052630
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20240043529", "103", 0⟩, ⟨"§ 3, stk. 4", "A20240043529", "103", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

end DkLaw.C.A20150052630
