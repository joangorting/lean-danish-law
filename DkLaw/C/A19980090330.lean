import DkLaw.Basic
import DkLaw.D.A20190028029

namespace DkLaw.C.A19980090330
open DkLaw

def extRefs_A20190028029_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "A20190028029", "32", 3⟩, ⟨"§ 10, stk. 3", "A20190028029", "32", 4⟩, ⟨"§ 10, stk. 3", "A20190028029", "32", 5⟩]
def expectedExtFaults_A20190028029_0 : List ParaFault := []
theorem ext_verified_A20190028029_0 : checkExtParaRefsTo DkLaw.D.A20190028029.law extRefs_A20190028029_0 = expectedExtFaults_A20190028029_0 := by decide +kernel

end DkLaw.C.A19980090330
