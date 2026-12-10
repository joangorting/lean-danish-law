import DkLaw.Basic
import DkLaw.D.A20240103629

namespace DkLaw.C.B20240092605
open DkLaw

def extRefs_A20240103629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103629", "14 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "18 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "20", 4⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20240103629", "22", 2⟩]
def expectedExtFaults_A20240103629_0 : List ParaFault := []
theorem ext_verified_A20240103629_0 : checkExtParaRefsTo DkLaw.D.A20240103629.law extRefs_A20240103629_0 = expectedExtFaults_A20240103629_0 := by decide +kernel

end DkLaw.C.B20240092605
