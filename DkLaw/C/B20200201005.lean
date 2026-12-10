import DkLaw.Basic
import DkLaw.D.A20210068629

namespace DkLaw.C.B20200201005
open DkLaw

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210068629", "10 c", 0⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

end DkLaw.C.B20200201005
