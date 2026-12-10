import DkLaw.Basic
import DkLaw.D.A20080047430

namespace DkLaw.C.B20250157905
open DkLaw

def extRefs_A20080047430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20080047430", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20080047430", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20080047430", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20080047430", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20080047430", "6", 3⟩]
def expectedExtFaults_A20080047430_0 : List ParaFault := []
theorem ext_verified_A20080047430_0 : checkExtParaRefsTo DkLaw.D.A20080047430.law extRefs_A20080047430_0 = expectedExtFaults_A20080047430_0 := by decide +kernel

end DkLaw.C.B20250157905
