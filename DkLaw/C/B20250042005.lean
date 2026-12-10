import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250042005
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 4", "A20260089629", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "199", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "199", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "202", 1⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250042005
