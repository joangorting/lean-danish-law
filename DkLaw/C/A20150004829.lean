import DkLaw.Basic
import DkLaw.D.A20140043329

namespace DkLaw.C.A20150004829
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 13, stk. 8", "A20140043329", "24", 0⟩, ⟨"§ 13, stk. 8", "A20140043329", "23", 2⟩, ⟨"§ 13, stk. 9", "A20140043329", "9", 0⟩, ⟨"§ 13, stk. 9", "A20140043329", "9 a", 0⟩, ⟨"§ 13, stk. 9", "A20140043329", "10", 0⟩, ⟨"§ 13, stk. 9", "A20140043329", "16", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

end DkLaw.C.A20150004829
