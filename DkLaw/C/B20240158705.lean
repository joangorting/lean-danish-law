import DkLaw.Basic
import DkLaw.D.A20230069029

namespace DkLaw.C.B20240158705
open DkLaw

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230069029", "4", 0⟩, ⟨"§ 1, stk. 1", "A20230069029", "11", 1⟩, ⟨"§ 1, stk. 1", "A20230069029", "38", 0⟩, ⟨"§ 1, stk. 4", "A20230069029", "4", 0⟩, ⟨"§ 1, stk. 4", "A20230069029", "11", 1⟩, ⟨"§ 1, stk. 4", "A20230069029", "38", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "45", 1⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

end DkLaw.C.B20240158705
