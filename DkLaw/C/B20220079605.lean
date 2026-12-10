import DkLaw.Basic
import DkLaw.D.A20250150029

namespace DkLaw.C.B20220079605
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1", "A20250150029", "7 p", 2⟩, ⟨"§ 1", "A20250150029", "7 p", 7⟩, ⟨"§ 3, stk. 2", "A20250150029", "7 p", 0⟩, ⟨"§ 3, stk. 3", "A20250150029", "7 p", 0⟩, ⟨"Indledning (hjemmel)", "A20250150029", "7 p", 7⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20220079605
