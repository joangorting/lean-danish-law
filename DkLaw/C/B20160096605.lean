import DkLaw.Basic
import DkLaw.D.A20250020629

namespace DkLaw.C.B20160096605
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250020629", "11", 1⟩, ⟨"§ 3, stk. 1", "A20250020629", "11", 3⟩, ⟨"§ 3, stk. 2", "A20250020629", "1", 2⟩, ⟨"§ 3, stk. 2", "A20250020629", "11", 1⟩, ⟨"§ 4, stk. 1", "A20250020629", "43", 3⟩, ⟨"§ 4, stk. 1", "A20250020629", "44", 4⟩, ⟨"§ 6", "A20250020629", "43", 3⟩, ⟨"§ 6", "A20250020629", "44", 4⟩, ⟨"§ 12, stk. 2", "A20250020629", "54", 5⟩, ⟨"§ 12, stk. 2", "A20250020629", "54", 6⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20160096605
