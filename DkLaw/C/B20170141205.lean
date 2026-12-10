import DkLaw.Basic
import DkLaw.D.A20250120029

namespace DkLaw.C.B20170141205
open DkLaw

def extRefs_A20250120029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250120029", "4 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "10 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "22 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "23", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "27", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "38 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "38 b", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "38 b", 3⟩, ⟨"Indledning (hjemmel)", "A20250120029", "38 b", 6⟩, ⟨"Indledning (hjemmel)", "A20250120029", "45", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "59", 4⟩, ⟨"Indledning (hjemmel)", "A20250120029", "59", 5⟩]
def expectedExtFaults_A20250120029_0 : List ParaFault := []
theorem ext_verified_A20250120029_0 : checkExtParaRefsTo DkLaw.D.A20250120029.law extRefs_A20250120029_0 = expectedExtFaults_A20250120029_0 := by decide +kernel

end DkLaw.C.B20170141205
