import DkLaw.Basic
import DkLaw.D.A20250120029

namespace DkLaw.C.B20250161605
open DkLaw

def extRefs_A20250120029_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20250120029", "59", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "55", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "55", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "59", 4⟩]
def expectedExtFaults_A20250120029_0 : List ParaFault := []
theorem ext_verified_A20250120029_0 : checkExtParaRefsTo DkLaw.D.A20250120029.law extRefs_A20250120029_0 = expectedExtFaults_A20250120029_0 := by decide +kernel

end DkLaw.C.B20250161605
