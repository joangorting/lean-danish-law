import DkLaw.Basic
import DkLaw.D.A20240090729

namespace DkLaw.C.B20250054805
open DkLaw

def extRefs_A20240090729_0 : List ExtParaRef := [⟨"§ 1", "A20240090729", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20240090729", "7", 2⟩]
def expectedExtFaults_A20240090729_0 : List ParaFault := []
theorem ext_verified_A20240090729_0 : checkExtParaRefsTo DkLaw.D.A20240090729.law extRefs_A20240090729_0 = expectedExtFaults_A20240090729_0 := by decide +kernel

end DkLaw.C.B20250054805
