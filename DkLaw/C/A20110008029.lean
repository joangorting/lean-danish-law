import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.A20110008029
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20250129429", "237", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "245", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "246", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "261", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "184", 1⟩, ⟨"§ 7, stk. 2", "A20250129429", "193", 1⟩, ⟨"§ 7, stk. 2", "A20250129429", "291", 2⟩, ⟨"§ 7, stk. 2", "A20250129429", "183 a", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "180", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "183", 1⟩, ⟨"§ 7, stk. 2", "A20250129429", "183", 2⟩, ⟨"§ 7, stk. 2", "A20250129429", "186", 1⟩, ⟨"§ 7, stk. 2", "A20250129429", "187", 1⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20110008029
