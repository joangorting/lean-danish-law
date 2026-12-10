import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250097505
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20260089629", "60", 1⟩, ⟨"§ 11, stk. 4", "A20260089629", "60", 0⟩, ⟨"§ 11, stk. 4", "A20260089629", "57", 0⟩, ⟨"§ 11, stk. 10", "A20260089629", "206 b", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "206 b", 4⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250097505
