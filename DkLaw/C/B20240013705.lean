import DkLaw.Basic
import DkLaw.D.A20250113629

namespace DkLaw.C.B20240013705
open DkLaw

def extRefs_A20250113629_0 : List ExtParaRef := [⟨"§ 1", "A20250113629", "5", 1⟩]
def expectedExtFaults_A20250113629_0 : List ParaFault := []
theorem ext_verified_A20250113629_0 : checkExtParaRefsTo DkLaw.D.A20250113629.law extRefs_A20250113629_0 = expectedExtFaults_A20250113629_0 := by decide +kernel

end DkLaw.C.B20240013705
