import DkLaw.Basic
import DkLaw.D.A20250120029

namespace DkLaw.C.B20250149905
open DkLaw

def extRefs_A20250120029_0 : List ExtParaRef := [⟨"§ 10, stk. 4", "A20250120029", "59", 7⟩, ⟨"Indledning (hjemmel)", "A20250120029", "4 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "7 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "45", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "59", 4⟩]
def expectedExtFaults_A20250120029_0 : List ParaFault := []
theorem ext_verified_A20250120029_0 : checkExtParaRefsTo DkLaw.D.A20250120029.law extRefs_A20250120029_0 = expectedExtFaults_A20250120029_0 := by decide +kernel

end DkLaw.C.B20250149905
