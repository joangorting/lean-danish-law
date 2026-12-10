import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20190114005
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260089629", "5", 1⟩, ⟨"§ 6, stk. 1", "A20260089629", "73 g", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "73 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "73 c", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "73 d", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "73 e", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "73 f", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "73 g", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20190114005
