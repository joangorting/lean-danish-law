import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20110135505
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240014729", "40", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "55 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20110135505
