import DkLaw.Basic
import DkLaw.D.A20240033529

namespace DkLaw.C.A20200038929
open DkLaw

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240033529", "10 a", 1⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

end DkLaw.C.A20200038929
