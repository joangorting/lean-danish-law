import DkLaw.Basic
import DkLaw.D.A20240011629

namespace DkLaw.C.B20190014505
open DkLaw

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240011629", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240011629", "18", 3⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

end DkLaw.C.B20190014505
