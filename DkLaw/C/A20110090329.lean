import DkLaw.Basic
import DkLaw.D.A20220034130

namespace DkLaw.C.A20110090329
open DkLaw

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 77 a, stk. 1", "A20220034130", "87", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

end DkLaw.C.A20110090329
