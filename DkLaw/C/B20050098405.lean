import DkLaw.Basic
import DkLaw.D.A20200059529

namespace DkLaw.C.B20050098405
open DkLaw

def extRefs_A20200059529_0 : List ExtParaRef := [⟨"§ 1", "A20200059529", "7", 0⟩, ⟨"§ 2", "A20200059529", "40", 3⟩]
def expectedExtFaults_A20200059529_0 : List ParaFault := []
theorem ext_verified_A20200059529_0 : checkExtParaRefsTo DkLaw.D.A20200059529.law extRefs_A20200059529_0 = expectedExtFaults_A20200059529_0 := by decide +kernel

end DkLaw.C.B20050098405
