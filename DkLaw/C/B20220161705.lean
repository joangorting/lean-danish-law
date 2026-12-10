import DkLaw.Basic
import DkLaw.D.A20190078629

namespace DkLaw.C.B20220161705
open DkLaw

def extRefs_A20190078629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078629", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20190078629", "47", 0⟩]
def expectedExtFaults_A20190078629_0 : List ParaFault := []
theorem ext_verified_A20190078629_0 : checkExtParaRefsTo DkLaw.D.A20190078629.law extRefs_A20190078629_0 = expectedExtFaults_A20190078629_0 := by decide +kernel

end DkLaw.C.B20220161705
