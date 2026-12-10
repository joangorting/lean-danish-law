import DkLaw.Basic
import DkLaw.D.A20250020629

namespace DkLaw.C.B20260075505
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 1", "A20250020629", "33", 0⟩, ⟨"§ 1", "A20250020629", "3", 1⟩, ⟨"§ 1", "A20250020629", "3 a", 0⟩, ⟨"§ 1", "A20250020629", "9", 3⟩, ⟨"§ 1", "A20250020629", "10", 3⟩, ⟨"§ 2, stk. 3", "A20250020629", "32", 0⟩, ⟨"§ 3, stk. 1", "A20250020629", "1", 2⟩, ⟨"§ 3, stk. 1", "A20250020629", "1", 3⟩, ⟨"§ 4", "A20250020629", "2", 0⟩, ⟨"§ 9, stk. 1", "A20250020629", "10", 2⟩, ⟨"§ 11, stk. 1", "A20250020629", "1", 2⟩, ⟨"§ 11, stk. 1", "A20250020629", "1", 3⟩, ⟨"§ 17, stk. 8", "A20250020629", "32", 3⟩, ⟨"Indledning (hjemmel)", "A20250020629", "3 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250020629", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20250020629", "33", 2⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20260075505
