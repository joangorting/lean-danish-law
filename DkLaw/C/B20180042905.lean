import DkLaw.Basic
import DkLaw.D.A20240114929

namespace DkLaw.C.B20180042905
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240114929", "56 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "57", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "63", 3⟩, ⟨"Indledning (hjemmel)", "A20240114929", "84", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "84", 3⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.B20180042905
