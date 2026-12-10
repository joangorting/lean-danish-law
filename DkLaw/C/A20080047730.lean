import DkLaw.Basic
import DkLaw.D.A20210006329

namespace DkLaw.C.A20080047730
open DkLaw

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210006329", "14", 0⟩, ⟨"§ 4, stk. 1", "A20210006329", "13", 0⟩, ⟨"§ 7, stk. 1", "A20210006329", "14", 0⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := []
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

end DkLaw.C.A20080047730
