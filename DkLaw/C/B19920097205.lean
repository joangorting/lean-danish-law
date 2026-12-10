import DkLaw.Basic
import DkLaw.D.A20210173629

namespace DkLaw.C.B19920097205
open DkLaw

def extRefs_A20210173629_0 : List ExtParaRef := [⟨"§ 4", "A20210173629", "2 a", 0⟩, ⟨"§ 5", "A20210173629", "2 a", 0⟩, ⟨"§ 6", "A20210173629", "1", 1⟩]
def expectedExtFaults_A20210173629_0 : List ParaFault := []
theorem ext_verified_A20210173629_0 : checkExtParaRefsTo DkLaw.D.A20210173629.law extRefs_A20210173629_0 = expectedExtFaults_A20210173629_0 := by decide +kernel

end DkLaw.C.B19920097205
