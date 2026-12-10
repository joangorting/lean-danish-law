import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250129105
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260089629", "157", 14⟩, ⟨"Indledning (hjemmel)", "A20260089629", "193 b", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260089629 § 157", "repealed_para"⟩]
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250129105
