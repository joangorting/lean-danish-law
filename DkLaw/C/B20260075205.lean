import DkLaw.Basic
import DkLaw.D.A20250020629

namespace DkLaw.C.B20260075205
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 1", "A20250020629", "3", 0⟩, ⟨"§ 1", "A20250020629", "10", 1⟩, ⟨"§ 2, stk. 4", "A20250020629", "1", 2⟩, ⟨"§ 3, stk. 2", "A20250020629", "3", 0⟩, ⟨"§ 3, stk. 2", "A20250020629", "10", 1⟩, ⟨"§ 8, stk. 1", "A20250020629", "3 c", 0⟩, ⟨"§ 9", "A20250020629", "2", 0⟩, ⟨"§ 9", "A20250020629", "3 c", 0⟩, ⟨"§ 10, stk. 1", "A20250020629", "3 c", 0⟩, ⟨"§ 10, stk. 2", "A20250020629", "3 c", 0⟩, ⟨"§ 24, stk. 1", "A20250020629", "2", 0⟩, ⟨"§ 27", "A20250020629", "32", 0⟩, ⟨"§ 28", "A20250020629", "8 a", 4⟩, ⟨"§ 30", "A20250020629", "32", 2⟩, ⟨"Indledning (hjemmel)", "A20250020629", "3 c", 2⟩, ⟨"Indledning (hjemmel)", "A20250020629", "4", 2⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20260075205
