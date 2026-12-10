import DkLaw.Basic
import DkLaw.D.A20170051129

namespace DkLaw.C.A20120010129
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 18 a, stk. 3", "A20170051129", "45", 0⟩, ⟨"§ 18 a, stk. 3", "A20170051129", "47", 0⟩, ⟨"§ 18 a, stk. 5", "A20170051129", "49", 0⟩, ⟨"§ 18 a, stk. 6", "A20170051129", "49", 0⟩, ⟨"§ 18 a, stk. 6", "A20170051129", "53 a", 0⟩, ⟨"§ 18 a, stk. 6", "A20170051129", "53", 1⟩, ⟨"§ 18 a, stk. 6", "A20170051129", "20", 0⟩, ⟨"§ 18 a, stk. 6", "A20170051129", "24", 0⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.A20120010129
