import DkLaw.Basic
import DkLaw.D.A20250120029
import DkLaw.D.A20260044229
import DkLaw.D.A20260084229

namespace DkLaw.C.B20220078905
open DkLaw

def extRefs_A20250120029_0 : List ExtParaRef := [⟨"§ 3", "A20250120029", "33", 0⟩]
def expectedExtFaults_A20250120029_0 : List ParaFault := []
theorem ext_verified_A20250120029_0 : checkExtParaRefsTo DkLaw.D.A20250120029.law extRefs_A20250120029_0 = expectedExtFaults_A20250120029_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044229", "46", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "72", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "74", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "74", 2⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "88", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20220078905
