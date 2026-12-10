import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.A20240093929
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20250129429", "119", 1⟩, ⟨"§ 7, stk. 2", "A20250129429", "119", 2⟩, ⟨"§ 7, stk. 2", "A20250129429", "119 b", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "123", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "216", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "237", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "243", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "246", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "266", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "288", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20240093929
