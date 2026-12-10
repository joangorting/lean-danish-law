import DkLaw.Basic
import DkLaw.D.A20200120929

namespace DkLaw.C.B20110113805
open DkLaw

def extRefs_A20200120929_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20200120929", "20", 0⟩]
def expectedExtFaults_A20200120929_0 : List ParaFault := []
theorem ext_verified_A20200120929_0 : checkExtParaRefsTo DkLaw.D.A20200120929.law extRefs_A20200120929_0 = expectedExtFaults_A20200120929_0 := by decide +kernel

end DkLaw.C.B20110113805
