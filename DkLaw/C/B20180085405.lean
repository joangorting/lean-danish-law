import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20180085405
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260089629", "26", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "27", 0⟩, ⟨"§ 2, stk. 1", "A20260089629", "26", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "27", 1⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20180085405
