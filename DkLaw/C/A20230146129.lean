import DkLaw.Basic
import DkLaw.D.A20240020029
import DkLaw.D.A20250129429

namespace DkLaw.C.A20230146129
open DkLaw

def extRefs_A20240020029_0 : List ExtParaRef := [⟨"§ 17 a, stk. 1", "A20240020029", "1", 0⟩]
def expectedExtFaults_A20240020029_0 : List ParaFault := []
theorem ext_verified_A20240020029_0 : checkExtParaRefsTo DkLaw.D.A20240020029.law extRefs_A20240020029_0 = expectedExtFaults_A20240020029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 10, stk. 6", "A20250129429", "152", 0⟩, ⟨"§ 10, stk. 6", "A20250129429", "152 c", 0⟩, ⟨"§ 10, stk. 6", "A20250129429", "152 f", 0⟩, ⟨"§ 17, stk. 4", "A20250129429", "152", 0⟩, ⟨"§ 17, stk. 4", "A20250129429", "152 c", 0⟩, ⟨"§ 17, stk. 4", "A20250129429", "152 f", 0⟩, ⟨"§ 26, stk. 4", "A20250129429", "152", 0⟩, ⟨"§ 26, stk. 4", "A20250129429", "152 a", 0⟩, ⟨"§ 26, stk. 4", "A20250129429", "152 c", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20230146129
