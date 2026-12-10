import DkLaw.Basic
import DkLaw.D.A20180061029

namespace DkLaw.C.B20150007805
open DkLaw

def extRefs_A20180061029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20180061029", "8", 0⟩, ⟨"§ 1, stk. 2", "A20180061029", "12 a", 0⟩, ⟨"§ 10", "A20180061029", "3 a", 0⟩, ⟨"§ 10", "A20180061029", "8", 0⟩, ⟨"§ 10", "A20180061029", "12 a", 0⟩, ⟨"Indledning (hjemmel)", "A20180061029", "3 b", 1⟩, ⟨"Indledning (hjemmel)", "A20180061029", "3 b", 2⟩, ⟨"Indledning (hjemmel)", "A20180061029", "3 c", 0⟩, ⟨"Indledning (hjemmel)", "A20180061029", "3 d", 0⟩]
def expectedExtFaults_A20180061029_0 : List ParaFault := []
theorem ext_verified_A20180061029_0 : checkExtParaRefsTo DkLaw.D.A20180061029.law extRefs_A20180061029_0 = expectedExtFaults_A20180061029_0 := by decide +kernel

end DkLaw.C.B20150007805
