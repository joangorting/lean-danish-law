import DkLaw.Basic
import DkLaw.D.A20260080529

namespace DkLaw.C.B20180066805
open DkLaw

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 1", "A20260080529", "110", 1⟩, ⟨"Indledning (hjemmel)", "A20260080529", "110", 1⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.B20180066805
