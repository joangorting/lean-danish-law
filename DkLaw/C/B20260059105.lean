import DkLaw.Basic
import DkLaw.D.A20250175830

namespace DkLaw.C.B20260059105
open DkLaw

def extRefs_A20250175830_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250175830", "29", 2⟩, ⟨"Indledning (hjemmel)", "A20250175830", "29", 3⟩, ⟨"Indledning (hjemmel)", "A20250175830", "33", 1⟩]
def expectedExtFaults_A20250175830_0 : List ParaFault := []
theorem ext_verified_A20250175830_0 : checkExtParaRefsTo DkLaw.D.A20250175830.law extRefs_A20250175830_0 = expectedExtFaults_A20250175830_0 := by decide +kernel

end DkLaw.C.B20260059105
