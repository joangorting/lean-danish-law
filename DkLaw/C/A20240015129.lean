import DkLaw.Basic
import DkLaw.D.A20230101029
import DkLaw.D.A20250129429

namespace DkLaw.C.A20240015129
open DkLaw

def extRefs_A20230101029_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20230101029", "28", 1⟩]
def expectedExtFaults_A20230101029_0 : List ParaFault := []
theorem ext_verified_A20230101029_0 : checkExtParaRefsTo DkLaw.D.A20230101029.law extRefs_A20230101029_0 = expectedExtFaults_A20230101029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20250129429", "78", 2⟩, ⟨"§ 31", "A20250129429", "152", 0⟩, ⟨"§ 31", "A20250129429", "152 d", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20240015129
