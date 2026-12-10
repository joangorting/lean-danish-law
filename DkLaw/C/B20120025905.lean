import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20120025905
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260089629", "158", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "214", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "222", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "254", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "264", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "265", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20120025905
