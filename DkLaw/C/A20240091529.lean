import DkLaw.Basic
import DkLaw.D.A20240033529

namespace DkLaw.C.A20240091529
open DkLaw

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240033529", "18 d", 0⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

end DkLaw.C.A20240091529
