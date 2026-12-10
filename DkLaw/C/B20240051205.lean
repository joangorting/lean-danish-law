import DkLaw.Basic
import DkLaw.D.A20250020629

namespace DkLaw.C.B20240051205
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250020629", "1", 2⟩, ⟨"§ 2, stk. 1", "A20250020629", "15 a", 0⟩, ⟨"§ 2, stk. 1", "A20250020629", "24", 0⟩, ⟨"§ 2, stk. 1", "A20250020629", "24 a", 0⟩, ⟨"§ 2, stk. 3", "A20250020629", "1", 2⟩, ⟨"§ 3, stk. 1", "A20250020629", "28 a", 0⟩, ⟨"§ 3, stk. 5", "A20250020629", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20250020629", "28", 3⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20240051205
