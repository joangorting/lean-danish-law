import DkLaw.Basic
import DkLaw.D.A20250128629

namespace DkLaw.C.B20230021005
open DkLaw

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250128629", "39 a", 2⟩, ⟨"§ 6, stk. 1", "A20250128629", "47 b", 1⟩, ⟨"§ 6, stk. 2", "A20250128629", "51", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "39 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "42 d", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "50", 0⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.B20230021005
