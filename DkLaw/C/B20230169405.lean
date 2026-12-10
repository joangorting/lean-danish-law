import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20230169405
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2", "A20260089629", "220 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "195", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20230169405
