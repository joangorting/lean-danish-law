import DkLaw.Basic
import DkLaw.D.A20240028029

namespace DkLaw.C.B20230061605
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240028029", "97 b", 1⟩, ⟨"§ 3, stk. 1", "A20240028029", "90", 0⟩, ⟨"§ 3, stk. 1", "A20240028029", "91", 0⟩, ⟨"§ 4, stk. 1", "A20240028029", "90", 0⟩, ⟨"§ 4, stk. 1", "A20240028029", "91", 0⟩, ⟨"§ 4, stk. 1", "A20240028029", "97 b", 1⟩, ⟨"Indledning (hjemmel)", "A20240028029", "97 b", 9⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

end DkLaw.C.B20230061605
