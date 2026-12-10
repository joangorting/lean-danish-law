import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20020101805
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 9", "A20230020529", "2", 1⟩, ⟨"§ 9", "A20230020529", "3", 0⟩, ⟨"§ 9", "A20230020529", "120", 0⟩, ⟨"§ 9", "A20230020529", "130", 1⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20020101805
