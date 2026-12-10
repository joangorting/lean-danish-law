import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250041905
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1", "A20260089629", "92", 0⟩, ⟨"§ 1", "A20260089629", "100", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "94 a", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250041905
