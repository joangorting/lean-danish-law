import DkLaw.Basic
import DkLaw.D.A20210028530

namespace DkLaw.C.B20260045105
open DkLaw

def extRefs_A20210028530_0 : List ExtParaRef := [⟨"§ 1", "A20210028530", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20210028530", "2", 5⟩]
def expectedExtFaults_A20210028530_0 : List ParaFault := []
theorem ext_verified_A20210028530_0 : checkExtParaRefsTo DkLaw.D.A20210028530.law extRefs_A20210028530_0 = expectedExtFaults_A20210028530_0 := by decide +kernel

end DkLaw.C.B20260045105
