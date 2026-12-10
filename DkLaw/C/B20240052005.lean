import DkLaw.Basic
import DkLaw.D.A20250020629

namespace DkLaw.C.B20240052005
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250020629", "1", 2⟩, ⟨"§ 1, stk. 2", "A20250020629", "24", 3⟩, ⟨"§ 2, stk. 1", "A20250020629", "24", 2⟩, ⟨"§ 6, stk. 3", "A20250020629", "15 a", 3⟩, ⟨"§ 6, stk. 4", "A20250020629", "15 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250020629", "24", 4⟩, ⟨"Indledning (hjemmel)", "A20250020629", "54", 2⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20240052005
