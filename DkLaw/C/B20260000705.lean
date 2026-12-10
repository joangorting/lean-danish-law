import DkLaw.Basic
import DkLaw.D.A20160120129

namespace DkLaw.C.B20260000705
open DkLaw

def extRefs_A20160120129_0 : List ExtParaRef := [⟨"§ 8, stk. 5", "A20160120129", "23", 0⟩, ⟨"§ 8, stk. 5", "A20160120129", "27", 0⟩]
def expectedExtFaults_A20160120129_0 : List ParaFault := []
theorem ext_verified_A20160120129_0 : checkExtParaRefsTo DkLaw.D.A20160120129.law extRefs_A20160120129_0 = expectedExtFaults_A20160120129_0 := by decide +kernel

end DkLaw.C.B20260000705
