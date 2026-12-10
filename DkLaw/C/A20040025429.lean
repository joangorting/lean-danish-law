import DkLaw.Basic
import DkLaw.D.A20170051029

namespace DkLaw.C.A20040025429
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20170051029", "40", 0⟩, ⟨"§ 2, stk. 1", "A20170051029", "44", 0⟩, ⟨"§ 6, stk. 1", "A20170051029", "35", 0⟩, ⟨"§ 8, stk. 2", "A20170051029", "4", 0⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

end DkLaw.C.A20040025429
