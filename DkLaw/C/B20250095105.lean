import DkLaw.Basic
import DkLaw.D.A20250120029
import DkLaw.D.A20260084229

namespace DkLaw.C.B20250095105
open DkLaw

def extRefs_A20250120029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250120029", "33", 0⟩, ⟨"§ 39, stk. 1", "A20250120029", "59", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "10 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "38 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "38 b", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "38 b", 3⟩, ⟨"Indledning (hjemmel)", "A20250120029", "38 b", 6⟩, ⟨"Indledning (hjemmel)", "A20250120029", "45", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "55", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "55", 3⟩, ⟨"Indledning (hjemmel)", "A20250120029", "56", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "59", 4⟩]
def expectedExtFaults_A20250120029_0 : List ParaFault := []
theorem ext_verified_A20250120029_0 : checkExtParaRefsTo DkLaw.D.A20250120029.law extRefs_A20250120029_0 = expectedExtFaults_A20250120029_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 39, stk. 1", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20250095105
