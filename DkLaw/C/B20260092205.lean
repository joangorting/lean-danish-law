import DkLaw.Basic
import DkLaw.D.A20210134729

namespace DkLaw.C.B20260092205
open DkLaw

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 8", "A20210134729", "95", 2⟩, ⟨"§ 8", "A20210134729", "95", 3⟩, ⟨"§ 9, stk. 4", "A20210134729", "95", 2⟩, ⟨"§ 9, stk. 4", "A20210134729", "95", 3⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

end DkLaw.C.B20260092205
