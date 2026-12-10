import DkLaw.Basic
import DkLaw.D.A20250128629

namespace DkLaw.C.B20230034105
open DkLaw

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 1", "A20250128629", "39 c", 3⟩, ⟨"§ 1", "A20250128629", "39 b", 1⟩, ⟨"§ 1", "A20250128629", "39 b", 2⟩, ⟨"§ 2, stk. 1", "A20250128629", "39 c", 1⟩, ⟨"§ 2, stk. 1", "A20250128629", "39 c", 9⟩, ⟨"§ 2, stk. 2", "A20250128629", "39 c", 1⟩, ⟨"§ 2, stk. 4", "A20250128629", "39 b", 1⟩, ⟨"§ 2, stk. 4", "A20250128629", "39 b", 2⟩, ⟨"§ 2, stk. 4", "A20250128629", "39 c", 1⟩, ⟨"§ 2, stk. 4", "A20250128629", "39 c", 9⟩, ⟨"§ 3, stk. 1", "A20250128629", "39 b", 1⟩, ⟨"§ 3, stk. 1", "A20250128629", "39 b", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "39 c", 10⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.B20230034105
