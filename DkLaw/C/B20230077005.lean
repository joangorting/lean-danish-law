import DkLaw.Basic
import DkLaw.D.A20240116629

namespace DkLaw.C.B20230077005
open DkLaw

def extRefs_A20240116629_0 : List ExtParaRef := [⟨"§ 1", "A20240116629", "5 b", 1⟩, ⟨"§ 8, stk. 3", "A20240116629", "5 b", 1⟩, ⟨"Indledning (hjemmel)", "A20240116629", "5 b", 3⟩, ⟨"Indledning (hjemmel)", "A20240116629", "32", 3⟩, ⟨"Indledning (hjemmel)", "A20240116629", "32", 4⟩]
def expectedExtFaults_A20240116629_0 : List ParaFault := []
theorem ext_verified_A20240116629_0 : checkExtParaRefsTo DkLaw.D.A20240116629.law extRefs_A20240116629_0 = expectedExtFaults_A20240116629_0 := by decide +kernel

end DkLaw.C.B20230077005
