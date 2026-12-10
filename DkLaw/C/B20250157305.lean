import DkLaw.Basic
import DkLaw.D.A20240092729
import DkLaw.D.A20250120029
import DkLaw.D.A20260084229

namespace DkLaw.C.B20250157305
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 2", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250120029_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20250120029", "59", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "7 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "38 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "38 e", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "41 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "45", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "55", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "55", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "59", 4⟩]
def expectedExtFaults_A20250120029_0 : List ParaFault := []
theorem ext_verified_A20250120029_0 : checkExtParaRefsTo DkLaw.D.A20250120029.law extRefs_A20250120029_0 = expectedExtFaults_A20250120029_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20250157305
