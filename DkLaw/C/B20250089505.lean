import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250089505
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "142", 1⟩, ⟨"§ 1, stk. 1", "A20260089629", "142", 3⟩, ⟨"§ 1, stk. 1", "A20260089629", "142", 7⟩, ⟨"§ 1, stk. 1", "A20260089629", "82 c", 1⟩, ⟨"§ 1, stk. 3", "A20260089629", "142", 1⟩, ⟨"§ 1, stk. 4", "A20260089629", "142", 3⟩, ⟨"§ 1, stk. 5", "A20260089629", "142", 7⟩, ⟨"§ 2, stk. 2", "A20260089629", "142", 3⟩, ⟨"§ 2, stk. 2", "A20260089629", "82 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "195", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250089505
