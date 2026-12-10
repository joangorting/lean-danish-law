import DkLaw.Basic
import DkLaw.D.A20240014729

namespace DkLaw.C.B20160087505
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 7", "A20240014729", "37", 4⟩, ⟨"Indledning (hjemmel)", "A20240014729", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "37", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "37", 3⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20160087505
