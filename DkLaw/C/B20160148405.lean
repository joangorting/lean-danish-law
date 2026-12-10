import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20160148405
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260089629", "220", 2⟩, ⟨"§ 3, stk. 1", "A20260089629", "220", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "220", 7⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20160148405
