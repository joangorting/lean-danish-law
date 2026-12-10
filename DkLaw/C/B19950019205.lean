import DkLaw.Basic
import DkLaw.D.A20170051029

namespace DkLaw.C.B19950019205
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20170051029", "4", 1⟩, ⟨"§ 11, stk. 2", "A20170051029", "4", 2⟩, ⟨"§ 47", "A20170051029", "40", 0⟩, ⟨"§ 47", "A20170051029", "44", 0⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

end DkLaw.C.B19950019205
