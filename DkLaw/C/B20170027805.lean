import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20170027805
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260089629", "12 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "12 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260089629", "12 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260089629", "58", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "58", 4⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20170027805
