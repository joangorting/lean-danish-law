import DkLaw.Basic
import DkLaw.D.A20250024529

namespace DkLaw.C.B20200051505
open DkLaw

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 1", "A20250024529", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20250024529", "4", 0⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

end DkLaw.C.B20200051505
