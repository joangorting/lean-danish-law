import DkLaw.Basic
import DkLaw.D.A20250106529
import DkLaw.D.A20260084229

namespace DkLaw.C.B20250146605
open DkLaw

def extRefs_A20250106529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250106529", "16 b", 0⟩, ⟨"§ 1, stk. 1", "A20250106529", "27", 2⟩, ⟨"§ 2, stk. 1", "A20250106529", "16 a", 0⟩, ⟨"§ 2, stk. 1", "A20250106529", "16 b", 0⟩, ⟨"§ 8", "A20250106529", "16 a", 0⟩, ⟨"§ 8", "A20250106529", "16 b", 0⟩, ⟨"§ 8", "A20250106529", "27", 2⟩, ⟨"Indledning (hjemmel)", "A20250106529", "54", 3⟩, ⟨"Indledning (hjemmel)", "A20250106529", "69", 1⟩, ⟨"Indledning (hjemmel)", "A20250106529", "69 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "72", 1⟩, ⟨"Indledning (hjemmel)", "A20250106529", "78", 0⟩]
def expectedExtFaults_A20250106529_0 : List ParaFault := []
theorem ext_verified_A20250106529_0 : checkExtParaRefsTo DkLaw.D.A20250106529.law extRefs_A20250106529_0 = expectedExtFaults_A20250106529_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260084229", "41", 0⟩, ⟨"§ 2, stk. 1", "A20260084229", "41 a", 0⟩, ⟨"§ 2, stk. 1", "A20260084229", "41 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20250146605
