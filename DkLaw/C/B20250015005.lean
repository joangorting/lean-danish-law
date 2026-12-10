import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250015005
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20260089629", "206", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "169", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "210", 4⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250015005
