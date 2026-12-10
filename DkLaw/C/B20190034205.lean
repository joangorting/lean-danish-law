import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20190034205
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230020529", "16 b", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "16 b", 3⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20190034205
