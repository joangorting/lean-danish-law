import DkLaw.Basic
import DkLaw.D.A20250128629

namespace DkLaw.C.B20260063805
open DkLaw

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20250128629", "47 b", 1⟩, ⟨"§ 10, stk. 2", "A20250128629", "51", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "42 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "50", 1⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.B20260063805
