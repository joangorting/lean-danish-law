import DkLaw.Basic
import DkLaw.D.A20210173629

namespace DkLaw.C.B20140095605
open DkLaw

def extRefs_A20210173629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210173629", "4 d", 0⟩, ⟨"Indledning (hjemmel)", "A20210173629", "10", 4⟩]
def expectedExtFaults_A20210173629_0 : List ParaFault := []
theorem ext_verified_A20210173629_0 : checkExtParaRefsTo DkLaw.D.A20210173629.law extRefs_A20210173629_0 = expectedExtFaults_A20210173629_0 := by decide +kernel

end DkLaw.C.B20140095605
