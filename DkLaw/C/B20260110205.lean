import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260110205
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "79", 2⟩, ⟨"§ 1, stk. 2", "A20260089629", "79", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "235", 4⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260110205
