import DkLaw.Basic
import DkLaw.D.A20250128629

namespace DkLaw.C.B20230020805
open DkLaw

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 2", "A20250128629", "6", 0⟩, ⟨"§ 9, stk. 1", "A20250128629", "47 b", 0⟩, ⟨"§ 9, stk. 2", "A20250128629", "51", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "42 e", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "50", 0⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.B20230020805
