import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.A20110063529
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1 b, stk. 2", "A20250129429", "7", 0⟩, ⟨"§ 1 b, stk. 2", "A20250129429", "10", 0⟩, ⟨"§ 1 b, stk. 2", "A20250129429", "10 a", 0⟩, ⟨"§ 1 b, stk. 2", "A20250129429", "10 b", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "160", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "63", 0⟩, ⟨"§ 2, stk. 2", "A20250129429", "160", 0⟩, ⟨"§ 2, stk. 2", "A20250129429", "63", 0⟩, ⟨"§ 2, stk. 10", "A20250129429", "6", 0⟩, ⟨"§ 2, stk. 10", "A20250129429", "9", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20110063529
