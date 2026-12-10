import DkLaw.Basic
import DkLaw.D.A20240114929

namespace DkLaw.C.B20250127105
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 5", "A20240114929", "56 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "56", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "71 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "84", 2⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.B20250127105
