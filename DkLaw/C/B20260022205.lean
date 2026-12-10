import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260022205
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2", "A20260089629", "220 a", 0⟩, ⟨"§ 4, stk. 2", "A20260089629", "138", 0⟩, ⟨"§ 4, stk. 3", "A20260089629", "140", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "195", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260022205
