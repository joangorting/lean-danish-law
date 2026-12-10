import DkLaw.Basic
import DkLaw.D.A20260036629

namespace DkLaw.C.B20240044805
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260036629", "11 c", 4⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

end DkLaw.C.B20240044805
