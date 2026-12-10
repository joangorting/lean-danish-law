import DkLaw.Basic
import DkLaw.D.A20260067629

namespace DkLaw.C.B20260034005
open DkLaw

def extRefs_A20260067629_0 : List ExtParaRef := [⟨"§ 3", "A20260067629", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20260067629", "24 a", 0⟩]
def expectedExtFaults_A20260067629_0 : List ParaFault := []
theorem ext_verified_A20260067629_0 : checkExtParaRefsTo DkLaw.D.A20260067629.law extRefs_A20260067629_0 = expectedExtFaults_A20260067629_0 := by decide +kernel

end DkLaw.C.B20260034005
