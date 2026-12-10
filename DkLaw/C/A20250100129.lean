import DkLaw.Basic
import DkLaw.D.A20210112229

namespace DkLaw.C.A20250100129
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 19, stk. 1", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

end DkLaw.C.A20250100129
