import DkLaw.Basic
import DkLaw.D.A20250120029
import DkLaw.D.A20260084229

namespace DkLaw.C.B20250086005
open DkLaw

def extRefs_A20250120029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250120029", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20250120029", "22", 4⟩, ⟨"Indledning (hjemmel)", "A20250120029", "22 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "30", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "31", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "32 c", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "38 f", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "43", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "45", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "46", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "59", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "59", 4⟩]
def expectedExtFaults_A20250120029_0 : List ParaFault := []
theorem ext_verified_A20250120029_0 : checkExtParaRefsTo DkLaw.D.A20250120029.law extRefs_A20250120029_0 = expectedExtFaults_A20250120029_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "51", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20250086005
