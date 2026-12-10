import DkLaw.Basic
import DkLaw.D.A20090038430

namespace DkLaw.C.B20090136305
open DkLaw

def extRefs_A20090038430_0 : List ExtParaRef := [⟨"§ 1", "A20090038430", "1", 0⟩, ⟨"§ 1", "A20090038430", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20090038430", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20090038430", "14", 0⟩]
def expectedExtFaults_A20090038430_0 : List ParaFault := []
theorem ext_verified_A20090038430_0 : checkExtParaRefsTo DkLaw.D.A20090038430.law extRefs_A20090038430_0 = expectedExtFaults_A20090038430_0 := by decide +kernel

end DkLaw.C.B20090136305
