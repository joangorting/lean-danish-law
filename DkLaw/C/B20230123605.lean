import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20230123605
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1", "A20260089629", "146", 1⟩, ⟨"§ 2", "A20260089629", "146", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "146", 5⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20230123605
