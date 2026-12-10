import DkLaw.Basic
import DkLaw.D.A20050002629

namespace DkLaw.C.B20160159305
open DkLaw

def extRefs_A20050002629_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20050002629", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20050002629", "9", 0⟩]
def expectedExtFaults_A20050002629_0 : List ParaFault := []
theorem ext_verified_A20050002629_0 : checkExtParaRefsTo DkLaw.D.A20050002629.law extRefs_A20050002629_0 = expectedExtFaults_A20050002629_0 := by decide +kernel

end DkLaw.C.B20160159305
