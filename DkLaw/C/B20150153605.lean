import DkLaw.Basic
import DkLaw.D.A20250020629

namespace DkLaw.C.B20150153605
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250020629", "3", 0⟩, ⟨"§ 1, stk. 1", "A20250020629", "10", 1⟩, ⟨"§ 1, stk. 1", "A20250020629", "1", 2⟩, ⟨"§ 1, stk. 1", "A20250020629", "1", 3⟩, ⟨"§ 8, stk. 1", "A20250020629", "3", 0⟩, ⟨"§ 8, stk. 1", "A20250020629", "10", 1⟩, ⟨"§ 8, stk. 1", "A20250020629", "1", 2⟩, ⟨"§ 8, stk. 1", "A20250020629", "1", 3⟩, ⟨"§ 8, stk. 2", "A20250020629", "13", 0⟩, ⟨"§ 8, stk. 2", "A20250020629", "17", 0⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20150153605
