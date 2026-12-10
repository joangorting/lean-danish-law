import DkLaw.Basic
import DkLaw.D.A20240014729
import DkLaw.D.A20250120029
import DkLaw.D.A20250129829
import DkLaw.D.A20260084229

namespace DkLaw.C.B20220022805
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 26, stk. 1", "A20240014729", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "24", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "24", 3⟩, ⟨"Indledning (hjemmel)", "A20240014729", "24", 4⟩, ⟨"Indledning (hjemmel)", "A20240014729", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "43 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "45 c", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 0⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20250120029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250120029", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "45", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "59", 4⟩]
def expectedExtFaults_A20250120029_0 : List ParaFault := []
theorem ext_verified_A20250120029_0 : checkExtParaRefsTo DkLaw.D.A20250120029.law extRefs_A20250120029_0 = expectedExtFaults_A20250120029_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 20, stk. 1", "A20250129829", "832", 0⟩, ⟨"§ 20, stk. 2", "A20250129829", "31", 2⟩, ⟨"§ 21", "A20250129829", "834", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20220022805
