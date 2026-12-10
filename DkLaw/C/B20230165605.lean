import DkLaw.Basic
import DkLaw.D.A20250104629

namespace DkLaw.C.B20230165605
open DkLaw

def extRefs_A20250104629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250104629", "15", 0⟩]
def expectedExtFaults_A20250104629_0 : List ParaFault := []
theorem ext_verified_A20250104629_0 : checkExtParaRefsTo DkLaw.D.A20250104629.law extRefs_A20250104629_0 = expectedExtFaults_A20250104629_0 := by decide +kernel

end DkLaw.C.B20230165605
