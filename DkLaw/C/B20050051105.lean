import DkLaw.Basic
import DkLaw.D.A20190127029

namespace DkLaw.C.B20050051105
open DkLaw

def extRefs_A20190127029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20190127029", "24", 1⟩, ⟨"§ 4, stk. 2", "A20190127029", "9", 0⟩]
def expectedExtFaults_A20190127029_0 : List ParaFault := []
theorem ext_verified_A20190127029_0 : checkExtParaRefsTo DkLaw.D.A20190127029.law extRefs_A20190127029_0 = expectedExtFaults_A20190127029_0 := by decide +kernel

end DkLaw.C.B20050051105
