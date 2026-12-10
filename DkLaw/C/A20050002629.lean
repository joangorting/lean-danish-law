import DkLaw.Basic
import DkLaw.D.A20210112229

namespace DkLaw.C.A20050002629
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 4", "A20210112229", "5", 0⟩, ⟨"§ 11, stk. 2", "A20210112229", "34", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

end DkLaw.C.A20050002629
