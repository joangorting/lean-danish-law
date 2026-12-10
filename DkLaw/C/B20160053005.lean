import DkLaw.Basic
import DkLaw.D.A20250035329

namespace DkLaw.C.B20160053005
open DkLaw

def extRefs_A20250035329_0 : List ExtParaRef := [⟨"§ 1", "A20250035329", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20250035329", "7", 7⟩, ⟨"Indledning (hjemmel)", "A20250035329", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20250035329", "19", 0⟩]
def expectedExtFaults_A20250035329_0 : List ParaFault := []
theorem ext_verified_A20250035329_0 : checkExtParaRefsTo DkLaw.D.A20250035329.law extRefs_A20250035329_0 = expectedExtFaults_A20250035329_0 := by decide +kernel

end DkLaw.C.B20160053005
