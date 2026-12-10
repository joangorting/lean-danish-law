import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250038405
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260089629", "5", 0⟩, ⟨"§ 4", "A20260089629", "41", 1⟩, ⟨"§ 6, stk. 2", "A20260089629", "5", 0⟩, ⟨"§ 6, stk. 3", "A20260089629", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "126 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "126 a", 5⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250038405
