import DkLaw.Basic
import DkLaw.D.A20260097629

namespace DkLaw.C.B20240140005
open DkLaw

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1", "A20260097629", "9", 1⟩, ⟨"§ 2", "A20260097629", "9", 1⟩, ⟨"§ 2", "A20260097629", "9 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260097629", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20260097629", "9 a", 2⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20240140005
