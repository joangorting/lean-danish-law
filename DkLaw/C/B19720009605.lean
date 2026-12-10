import DkLaw.Basic
import DkLaw.D.A20170051129

namespace DkLaw.C.B19720009605
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 1", "A20170051129", "6", 1⟩, ⟨"§ 2, stk. 2", "A20170051129", "58", 1⟩, ⟨"§ 3, stk. 1", "A20170051129", "34", 1⟩, ⟨"§ 8, stk. 5", "A20170051129", "58", 1⟩, ⟨"§ 8, stk. 6", "A20170051129", "58", 3⟩, ⟨"§ 9, stk. 1", "A20170051129", "31", 1⟩, ⟨"§ 9, stk. 1", "A20170051129", "31", 2⟩, ⟨"§ 9, stk. 1", "A20170051129", "33", 2⟩, ⟨"§ 9, stk. 3", "A20170051129", "28", 0⟩, ⟨"§ 9, stk. 3", "A20170051129", "33", 2⟩, ⟨"§ 9, stk. 3", "A20170051129", "31", 1⟩, ⟨"§ 9, stk. 3", "A20170051129", "31", 2⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.B19720009605
