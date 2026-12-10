import DkLaw.Basic
import DkLaw.D.A20260067629

namespace DkLaw.C.B20210040505
open DkLaw

def extRefs_A20260067629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260067629", "1 a", 3⟩]
def expectedExtFaults_A20260067629_0 : List ParaFault := []
theorem ext_verified_A20260067629_0 : checkExtParaRefsTo DkLaw.D.A20260067629.law extRefs_A20260067629_0 = expectedExtFaults_A20260067629_0 := by decide +kernel

end DkLaw.C.B20210040505
