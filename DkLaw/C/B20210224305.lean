import DkLaw.Basic
import DkLaw.D.A20240092729
import DkLaw.D.A20250106529
import DkLaw.D.A20260084229

namespace DkLaw.C.B20210224305
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 20, stk. 1", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250106529_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20250106529", "9", 1⟩, ⟨"§ 5, stk. 7", "A20250106529", "9", 3⟩, ⟨"§ 5, stk. 8", "A20250106529", "9", 2⟩, ⟨"§ 7, stk. 1", "A20250106529", "16 a", 0⟩, ⟨"§ 7, stk. 1", "A20250106529", "16 b", 0⟩, ⟨"§ 25, stk. 2", "A20250106529", "6", 0⟩, ⟨"§ 25, stk. 2", "A20250106529", "8", 0⟩, ⟨"§ 25, stk. 5", "A20250106529", "16 a", 0⟩, ⟨"§ 25, stk. 5", "A20250106529", "16 b", 0⟩, ⟨"§ 37, stk. 1", "A20250106529", "16 a", 0⟩, ⟨"§ 37, stk. 1", "A20250106529", "16 b", 0⟩, ⟨"§ 40, stk. 1", "A20250106529", "25", 0⟩, ⟨"§ 40, stk. 1", "A20250106529", "91", 1⟩, ⟨"§ 40, stk. 2", "A20250106529", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20250106529", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20250106529", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20250106529", "6", 4⟩, ⟨"Indledning (hjemmel)", "A20250106529", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20250106529", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20250106529", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20250106529", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20250106529", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20250106529", "9 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "34 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "45", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "45 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "59 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250106529", "59 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250106529", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "69", 1⟩, ⟨"Indledning (hjemmel)", "A20250106529", "69", 2⟩, ⟨"Indledning (hjemmel)", "A20250106529", "69", 4⟩, ⟨"Indledning (hjemmel)", "A20250106529", "78", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "92", 0⟩]
def expectedExtFaults_A20250106529_0 : List ParaFault := [⟨"§ 40, stk. 1", "A20250106529 § 25", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20250106529 § 45 a", "repealed_para"⟩]
theorem ext_verified_A20250106529_0 : checkExtParaRefsTo DkLaw.D.A20250106529.law extRefs_A20250106529_0 = expectedExtFaults_A20250106529_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "90", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20210224305
