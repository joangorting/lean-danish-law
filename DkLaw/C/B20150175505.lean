import DkLaw.Basic
import DkLaw.D.A20250120029

namespace DkLaw.C.B20150175505
open DkLaw

def extRefs_A20250120029_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250120029", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "10 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "38 d", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "45", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "51", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "51 c", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "56", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "59", 4⟩]
def expectedExtFaults_A20250120029_0 : List ParaFault := []
theorem ext_verified_A20250120029_0 : checkExtParaRefsTo DkLaw.D.A20250120029.law extRefs_A20250120029_0 = expectedExtFaults_A20250120029_0 := by decide +kernel

end DkLaw.C.B20150175505
