import DkLaw.Basic
import DkLaw.D.A20200096630

namespace DkLaw.C.A20210258530
open DkLaw

def extRefs_A20200096630_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20200096630", "4", 0⟩]
def expectedExtFaults_A20200096630_0 : List ParaFault := []
theorem ext_verified_A20200096630_0 : checkExtParaRefsTo DkLaw.D.A20200096630.law extRefs_A20200096630_0 = expectedExtFaults_A20200096630_0 := by decide +kernel

end DkLaw.C.A20210258530
