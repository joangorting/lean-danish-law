import DkLaw.Basic
import DkLaw.D.A20240043529

namespace DkLaw.C.A20070024430
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "A20240043529", "57", 0⟩, ⟨"§ 5, stk. 4", "A20240043529", "58", 0⟩, ⟨"§ 5, stk. 4", "A20240043529", "51", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

end DkLaw.C.A20070024430
