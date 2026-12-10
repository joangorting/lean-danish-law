import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20150090805
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240014729", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "45 c", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "55", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "55", 3⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20150090805
