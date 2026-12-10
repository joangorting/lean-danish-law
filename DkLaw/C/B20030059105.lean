import DkLaw.Basic
import DkLaw.D.A20160120129

namespace DkLaw.C.B20030059105
open DkLaw

def extRefs_A20160120129_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20160120129", "1", 2⟩, ⟨"§ 2, stk. 3", "A20160120129", "1", 3⟩, ⟨"§ 3, stk. 3", "A20160120129", "7", 1⟩]
def expectedExtFaults_A20160120129_0 : List ParaFault := []
theorem ext_verified_A20160120129_0 : checkExtParaRefsTo DkLaw.D.A20160120129.law extRefs_A20160120129_0 = expectedExtFaults_A20160120129_0 := by decide +kernel

end DkLaw.C.B20030059105
