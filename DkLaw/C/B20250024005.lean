import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20250024005
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20230020529", "117", 3⟩, ⟨"Indledning (hjemmel)", "A20230020529", "117", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20250024005
