import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.A20150112329
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 22, stk. 2", "A20250129429", "144", 0⟩, ⟨"§ 22, stk. 2", "A20250129429", "150", 0⟩, ⟨"§ 22, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 22, stk. 2", "A20250129429", "155", 0⟩, ⟨"§ 22, stk. 2", "A20250129429", "157", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20150112329
