import DkLaw.Basic
import DkLaw.D.A20240116629

namespace DkLaw.C.B20210006505
open DkLaw

def extRefs_A20240116629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240116629", "16", 1⟩, ⟨"§ 4, stk. 4", "A20240116629", "15", 1⟩, ⟨"§ 5, stk. 8", "A20240116629", "15", 1⟩, ⟨"Indledning (hjemmel)", "A20240116629", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20240116629", "18 a", 4⟩, ⟨"Indledning (hjemmel)", "A20240116629", "33", 0⟩]
def expectedExtFaults_A20240116629_0 : List ParaFault := []
theorem ext_verified_A20240116629_0 : checkExtParaRefsTo DkLaw.D.A20240116629.law extRefs_A20240116629_0 = expectedExtFaults_A20240116629_0 := by decide +kernel

end DkLaw.C.B20210006505
