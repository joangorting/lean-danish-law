import DkLaw.Basic
import DkLaw.D.A20260044829

namespace DkLaw.C.B20160097805
open DkLaw

def extRefs_A20260044829_0 : List ExtParaRef := [⟨"§ 7", "A20260044829", "16", 5⟩, ⟨"Indledning (hjemmel)", "A20260044829", "16", 3⟩]
def expectedExtFaults_A20260044829_0 : List ParaFault := []
theorem ext_verified_A20260044829_0 : checkExtParaRefsTo DkLaw.D.A20260044829.law extRefs_A20260044829_0 = expectedExtFaults_A20260044829_0 := by decide +kernel

end DkLaw.C.B20160097805
