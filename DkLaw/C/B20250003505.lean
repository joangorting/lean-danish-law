import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20250003505
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230020529", "103", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "105", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20250003505
