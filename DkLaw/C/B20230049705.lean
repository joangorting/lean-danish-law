import DkLaw.Basic
import DkLaw.D.A20260080529

namespace DkLaw.C.B20230049705
open DkLaw

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260080529", "109 c", 0⟩, ⟨"§ 2, stk. 1", "A20260080529", "109 c", 0⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.B20230049705
