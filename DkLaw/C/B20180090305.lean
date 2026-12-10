import DkLaw.Basic
import DkLaw.D.A20190127029

namespace DkLaw.C.B20180090305
open DkLaw

def extRefs_A20190127029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20190127029", "24 a", 1⟩, ⟨"§ 1, stk. 1", "A20190127029", "24 a", 2⟩, ⟨"§ 2, stk. 1", "A20190127029", "24 b", 1⟩, ⟨"§ 2, stk. 4", "A20190127029", "24 b", 1⟩, ⟨"§ 4, stk. 1", "A20190127029", "24 b", 2⟩, ⟨"Indledning (hjemmel)", "A20190127029", "24 c", 0⟩, ⟨"Indledning (hjemmel)", "A20190127029", "24 e", 0⟩]
def expectedExtFaults_A20190127029_0 : List ParaFault := []
theorem ext_verified_A20190127029_0 : checkExtParaRefsTo DkLaw.D.A20190127029.law extRefs_A20190127029_0 = expectedExtFaults_A20190127029_0 := by decide +kernel

end DkLaw.C.B20180090305
