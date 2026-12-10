import DkLaw.Basic
import DkLaw.D.A20250043430

namespace DkLaw.C.B20250065305
open DkLaw

def extRefs_A20250043430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250043430", "11", 8⟩, ⟨"Indledning (hjemmel)", "A20250043430", "32", 3⟩]
def expectedExtFaults_A20250043430_0 : List ParaFault := []
theorem ext_verified_A20250043430_0 : checkExtParaRefsTo DkLaw.D.A20250043430.law extRefs_A20250043430_0 = expectedExtFaults_A20250043430_0 := by decide +kernel

end DkLaw.C.B20250065305
