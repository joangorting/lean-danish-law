import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20180049005
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "60", 1⟩, ⟨"§ 2, stk. 1", "A20260089629", "60", 1⟩, ⟨"§ 4, stk. 1", "A20260089629", "60", 1⟩, ⟨"§ 5, stk. 2", "A20260089629", "227", 3⟩, ⟨"§ 5, stk. 2", "A20260089629", "227", 5⟩, ⟨"§ 5, stk. 2", "A20260089629", "227", 6⟩, ⟨"Indledning (hjemmel)", "A20260089629", "57 d", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "195", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "273 a", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20180049005
