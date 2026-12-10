import DkLaw.Basic
import DkLaw.D.A20240039629

namespace DkLaw.C.B20250005005
open DkLaw

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240039629", "23", 0⟩, ⟨"Indledning (hjemmel)", "A20240039629", "30", 0⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := []
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

end DkLaw.C.B20250005005
