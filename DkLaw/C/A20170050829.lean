import DkLaw.Basic
import DkLaw.D.A20170051029

namespace DkLaw.C.A20170050829
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20170051029", "40", 0⟩, ⟨"§ 2, stk. 5", "A20170051029", "27", 1⟩, ⟨"§ 3", "A20170051029", "27", 0⟩, ⟨"§ 5", "A20170051029", "4", 0⟩, ⟨"§ 6, stk. 2", "A20170051029", "4", 0⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

end DkLaw.C.A20170050829
