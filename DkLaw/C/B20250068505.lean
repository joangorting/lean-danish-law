import DkLaw.Basic
import DkLaw.D.A20160033629

namespace DkLaw.C.B20250068505
open DkLaw

def extRefs_A20160033629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20160033629", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20160033629", "17", 2⟩, ⟨"Indledning (hjemmel)", "A20160033629", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20160033629", "46", 1⟩]
def expectedExtFaults_A20160033629_0 : List ParaFault := []
theorem ext_verified_A20160033629_0 : checkExtParaRefsTo DkLaw.D.A20160033629.law extRefs_A20160033629_0 = expectedExtFaults_A20160033629_0 := by decide +kernel

end DkLaw.C.B20250068505
