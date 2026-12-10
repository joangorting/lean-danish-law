import DkLaw.Basic
import DkLaw.D.A20250020629

namespace DkLaw.C.B20260044905
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250020629", "2", 0⟩, ⟨"§ 3, stk. 1", "A20250020629", "15 a", 0⟩, ⟨"§ 3, stk. 1", "A20250020629", "24", 0⟩, ⟨"§ 3, stk. 1", "A20250020629", "26", 0⟩, ⟨"§ 3, stk. 3", "A20250020629", "15 a", 0⟩, ⟨"§ 3, stk. 3", "A20250020629", "16", 1⟩, ⟨"§ 3, stk. 3", "A20250020629", "16", 2⟩, ⟨"§ 3, stk. 3", "A20250020629", "24", 0⟩, ⟨"§ 3, stk. 3", "A20250020629", "26", 0⟩, ⟨"§ 3, stk. 3", "A20250020629", "30", 0⟩, ⟨"§ 6, stk. 3", "A20250020629", "48", 0⟩, ⟨"Indledning (hjemmel)", "A20250020629", "15", 5⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20260044905
