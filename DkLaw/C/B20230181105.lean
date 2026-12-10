import DkLaw.Basic
import DkLaw.D.A20230176430

namespace DkLaw.C.B20230181105
open DkLaw

def extRefs_A20230176430_0 : List ExtParaRef := [⟨"§ 2", "A20230176430", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20230176430", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20230176430", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20230176430", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20230176430", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20230176430", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20230176430", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20230176430", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20230176430", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20230176430", "7", 5⟩, ⟨"Indledning (hjemmel)", "A20230176430", "7", 6⟩]
def expectedExtFaults_A20230176430_0 : List ParaFault := []
theorem ext_verified_A20230176430_0 : checkExtParaRefsTo DkLaw.D.A20230176430.law extRefs_A20230176430_0 = expectedExtFaults_A20230176430_0 := by decide +kernel

end DkLaw.C.B20230181105
