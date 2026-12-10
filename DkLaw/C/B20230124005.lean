import DkLaw.Basic
import DkLaw.D.A20140043329

namespace DkLaw.C.B20230124005
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20140043329", "19", 0⟩, ⟨"§ 23, stk. 2", "A20140043329", "19", 0⟩, ⟨"§ 23, stk. 3", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

end DkLaw.C.B20230124005
