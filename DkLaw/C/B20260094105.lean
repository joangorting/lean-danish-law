import DkLaw.Basic
import DkLaw.D.A20210173629

namespace DkLaw.C.B20260094105
open DkLaw

def extRefs_A20210173629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210173629", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20210173629", "1", 6⟩, ⟨"Indledning (hjemmel)", "A20210173629", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20210173629", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20210173629", "2 a", 3⟩, ⟨"Indledning (hjemmel)", "A20210173629", "2 a", 5⟩, ⟨"Indledning (hjemmel)", "A20210173629", "2 b", 0⟩, ⟨"Indledning (hjemmel)", "A20210173629", "2 c", 1⟩, ⟨"Indledning (hjemmel)", "A20210173629", "2 c", 3⟩, ⟨"Indledning (hjemmel)", "A20210173629", "2 e", 0⟩, ⟨"Indledning (hjemmel)", "A20210173629", "2 g", 0⟩, ⟨"Indledning (hjemmel)", "A20210173629", "10", 5⟩]
def expectedExtFaults_A20210173629_0 : List ParaFault := []
theorem ext_verified_A20210173629_0 : checkExtParaRefsTo DkLaw.D.A20210173629.law extRefs_A20210173629_0 = expectedExtFaults_A20210173629_0 := by decide +kernel

end DkLaw.C.B20260094105
