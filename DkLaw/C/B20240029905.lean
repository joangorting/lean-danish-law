import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20240029905
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 2", "A20230020529", "14", 0⟩, ⟨"§ 4, stk. 1", "A20230020529", "14", 0⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20240029905
