import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20250059005
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240014729", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "45 c", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "58 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20250059005
