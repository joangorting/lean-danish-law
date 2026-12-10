import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20240172205
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1", "A20260089629", "121", 1⟩, ⟨"§ 1", "A20260089629", "121", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "17", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "17", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "17", 6⟩, ⟨"Indledning (hjemmel)", "A20260089629", "17", 7⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20240172205
