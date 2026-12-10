import DkLaw.Basic
import DkLaw.D.A20240116629

namespace DkLaw.C.B20250025005
open DkLaw

def extRefs_A20240116629_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20240116629", "15", 4⟩, ⟨"Indledning (hjemmel)", "A20240116629", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20240116629", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20240116629", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20240116629", "15", 4⟩]
def expectedExtFaults_A20240116629_0 : List ParaFault := []
theorem ext_verified_A20240116629_0 : checkExtParaRefsTo DkLaw.D.A20240116629.law extRefs_A20240116629_0 = expectedExtFaults_A20240116629_0 := by decide +kernel

end DkLaw.C.B20250025005
