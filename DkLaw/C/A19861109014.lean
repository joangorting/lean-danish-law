import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.A19861109014
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250129429", "84", 1⟩, ⟨"§ 3, stk. 5", "A20250129429", "84", 1⟩, ⟨"§ 8, stk. 2", "A20250129429", "98", 0⟩, ⟨"§ 8, stk. 2", "A20250129429", "99", 0⟩, ⟨"§ 8, stk. 2", "A20250129429", "111", 1⟩, ⟨"§ 8, stk. 2", "A20250129429", "180", 0⟩, ⟨"§ 8, stk. 2", "A20250129429", "183", 2⟩, ⟨"§ 8, stk. 2", "A20250129429", "237", 0⟩, ⟨"§ 8, stk. 2", "A20250129429", "245", 0⟩, ⟨"§ 8, stk. 2", "A20250129429", "246", 0⟩, ⟨"§ 8, stk. 2", "A20250129429", "250", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A19861109014
