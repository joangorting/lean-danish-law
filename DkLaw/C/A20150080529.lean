import DkLaw.Basic
import DkLaw.D.A20210134729

namespace DkLaw.C.A20150080529
open DkLaw

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "A20210134729", "36", 0⟩, ⟨"§ 22, stk. 1", "A20210134729", "36", 0⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

end DkLaw.C.A20150080529
