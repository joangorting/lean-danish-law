import DkLaw.Basic
import DkLaw.D.A20230038629

namespace DkLaw.C.B20260101805
open DkLaw

def extRefs_A20230038629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230038629", "28", 0⟩]
def expectedExtFaults_A20230038629_0 : List ParaFault := []
theorem ext_verified_A20230038629_0 : checkExtParaRefsTo DkLaw.D.A20230038629.law extRefs_A20230038629_0 = expectedExtFaults_A20230038629_0 := by decide +kernel

end DkLaw.C.B20260101805
