import DkLaw.Basic
import DkLaw.D.A20240114929

namespace DkLaw.C.B20250106305
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240114929", "56 c", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "56 c", 3⟩, ⟨"Indledning (hjemmel)", "A20240114929", "56 d", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "56 d", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "56 d", 4⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.B20250106305
