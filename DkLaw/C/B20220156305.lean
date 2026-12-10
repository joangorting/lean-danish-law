import DkLaw.Basic
import DkLaw.D.A20190127029

namespace DkLaw.C.B20220156305
open DkLaw

def extRefs_A20190127029_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20190127029", "12", 0⟩, ⟨"§ 2, stk. 1", "A20190127029", "11", 2⟩, ⟨"§ 2, stk. 1", "A20190127029", "11", 3⟩, ⟨"§ 3", "A20190127029", "11", 0⟩, ⟨"§ 3", "A20190127029", "12", 0⟩]
def expectedExtFaults_A20190127029_0 : List ParaFault := []
theorem ext_verified_A20190127029_0 : checkExtParaRefsTo DkLaw.D.A20190127029.law extRefs_A20190127029_0 = expectedExtFaults_A20190127029_0 := by decide +kernel

end DkLaw.C.B20220156305
