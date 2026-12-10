import DkLaw.Basic
import DkLaw.D.A20260046529

namespace DkLaw.C.B20240173805
open DkLaw

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260046529", "20", 2⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20240173805
