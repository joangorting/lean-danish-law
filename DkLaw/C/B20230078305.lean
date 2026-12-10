import DkLaw.Basic
import DkLaw.D.A20240116629

namespace DkLaw.C.B20230078305
open DkLaw

def extRefs_A20240116629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240116629", "15 a", 1⟩, ⟨"§ 1, stk. 1", "A20240116629", "15", 2⟩, ⟨"§ 1, stk. 1", "A20240116629", "15", 3⟩, ⟨"§ 2", "A20240116629", "15", 2⟩, ⟨"§ 3", "A20240116629", "15", 1⟩, ⟨"§ 3", "A20240116629", "15", 2⟩, ⟨"§ 3", "A20240116629", "15", 3⟩, ⟨"§ 3", "A20240116629", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20240116629", "15 a", 3⟩]
def expectedExtFaults_A20240116629_0 : List ParaFault := []
theorem ext_verified_A20240116629_0 : checkExtParaRefsTo DkLaw.D.A20240116629.law extRefs_A20240116629_0 = expectedExtFaults_A20240116629_0 := by decide +kernel

end DkLaw.C.B20230078305
