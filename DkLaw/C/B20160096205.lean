import DkLaw.Basic
import DkLaw.D.A20250020629

namespace DkLaw.C.B20160096205
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 1", "A20250020629", "13", 0⟩, ⟨"§ 2, stk. 2", "A20250020629", "13", 4⟩, ⟨"§ 6, stk. 1", "A20250020629", "13", 0⟩, ⟨"§ 6, stk. 2", "A20250020629", "13", 5⟩, ⟨"§ 7, stk. 1", "A20250020629", "6", 0⟩, ⟨"§ 7, stk. 1", "A20250020629", "13", 2⟩, ⟨"§ 7, stk. 2", "A20250020629", "13", 2⟩, ⟨"§ 8, stk. 1", "A20250020629", "13", 2⟩, ⟨"§ 8, stk. 3", "A20250020629", "13", 2⟩, ⟨"§ 9, stk. 1", "A20250020629", "13", 5⟩, ⟨"§ 9, stk. 3", "A20250020629", "13", 5⟩, ⟨"§ 10, stk. 1", "A20250020629", "13", 2⟩, ⟨"§ 11, stk. 1", "A20250020629", "13", 2⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20160096205
