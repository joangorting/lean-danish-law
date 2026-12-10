import DkLaw.Basic
import DkLaw.D.A20210258430

namespace DkLaw.C.B20240042605
open DkLaw

def extRefs_A20210258430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210258430", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20210258430", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20210258430", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20210258430", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20210258430", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20210258430", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20210258430", "10", 4⟩]
def expectedExtFaults_A20210258430_0 : List ParaFault := []
theorem ext_verified_A20210258430_0 : checkExtParaRefsTo DkLaw.D.A20210258430.law extRefs_A20210258430_0 = expectedExtFaults_A20210258430_0 := by decide +kernel

end DkLaw.C.B20240042605
