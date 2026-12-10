import DkLaw.Basic
import DkLaw.D.A20240043529

namespace DkLaw.C.A19770027130
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20240043529", "44", 0⟩, ⟨"§ 6, stk. 2", "A20240043529", "45", 0⟩, ⟨"§ 6, stk. 2", "A20240043529", "47", 0⟩, ⟨"§ 6, stk. 2", "A20240043529", "67", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

end DkLaw.C.A19770027130
