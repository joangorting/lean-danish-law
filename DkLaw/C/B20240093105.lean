import DkLaw.Basic
import DkLaw.D.A20190121729
import DkLaw.D.A20240092729
import DkLaw.D.A20250106529
import DkLaw.D.A20250129829
import DkLaw.D.A20260084229

namespace DkLaw.C.B20240093105
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 10, stk. 11", "A20190121729", "69", 1⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 3", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250106529_0 : List ExtParaRef := [⟨"§ 7, stk. 5", "A20250106529", "16 a", 0⟩, ⟨"§ 7, stk. 5", "A20250106529", "16 b", 0⟩, ⟨"§ 22, stk. 8", "A20250106529", "72", 2⟩, ⟨"§ 24, stk. 2", "A20250106529", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "5 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250106529", "5 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "5 c", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "45", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "54", 1⟩, ⟨"Indledning (hjemmel)", "A20250106529", "59 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250106529", "59 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250106529", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "69 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250106529", "69 b", 2⟩, ⟨"Indledning (hjemmel)", "A20250106529", "72", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "78", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "97 a", 1⟩]
def expectedExtFaults_A20250106529_0 : List ParaFault := []
theorem ext_verified_A20250106529_0 : checkExtParaRefsTo DkLaw.D.A20250106529.law extRefs_A20250106529_0 = expectedExtFaults_A20250106529_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20250129829", "834", 1⟩, ⟨"§ 25, stk. 2", "A20250129829", "752", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 7, stk. 5", "A20260084229", "33", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20240093105
