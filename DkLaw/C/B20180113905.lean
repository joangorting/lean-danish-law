import DkLaw.Basic
import DkLaw.D.A20160120129

namespace DkLaw.C.B20180113905
open DkLaw

def extRefs_A20160120129_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20160120129", "7", 0⟩, ⟨"§ 5, stk. 3", "A20160120129", "7", 0⟩]
def expectedExtFaults_A20160120129_0 : List ParaFault := []
theorem ext_verified_A20160120129_0 : checkExtParaRefsTo DkLaw.D.A20160120129.law extRefs_A20160120129_0 = expectedExtFaults_A20160120129_0 := by decide +kernel

end DkLaw.C.B20180113905
