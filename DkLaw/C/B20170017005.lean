import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20170017005
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 14, stk. 3", "A20260089629", "78", 3⟩, ⟨"§ 14, stk. 3", "A20260089629", "78", 7⟩, ⟨"Indledning (hjemmel)", "A20260089629", "78", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "78", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "78", 6⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20170017005
