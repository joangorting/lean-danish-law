import DkLaw.Basic
import DkLaw.D.A20190127029

namespace DkLaw.C.B20220156105
open DkLaw

def extRefs_A20190127029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20190127029", "24 a", 1⟩, ⟨"§ 1, stk. 1", "A20190127029", "24 a", 2⟩, ⟨"§ 2, stk. 1", "A20190127029", "24 b", 1⟩, ⟨"§ 2, stk. 4", "A20190127029", "24 b", 1⟩, ⟨"§ 4, stk. 1", "A20190127029", "24 b", 2⟩, ⟨"§ 4, stk. 1", "A20190127029", "24 a", 3⟩]
def expectedExtFaults_A20190127029_0 : List ParaFault := [⟨"§ 4, stk. 1", "A20190127029 § 24 a, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20190127029_0 : checkExtParaRefsTo DkLaw.D.A20190127029.law extRefs_A20190127029_0 = expectedExtFaults_A20190127029_0 := by decide +kernel

end DkLaw.C.B20220156105
