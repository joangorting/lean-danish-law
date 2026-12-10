import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20220087330
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20250129429", "68", 0⟩, ⟨"§ 6, stk. 3", "A20250129429", "69", 0⟩, ⟨"§ 6, stk. 3", "A20250129429", "70", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250129829", "792 a", 2⟩, ⟨"§ 2, stk. 1", "A20250129829", "792 b", 1⟩, ⟨"§ 3, stk. 1", "A20250129829", "792 a", 1⟩, ⟨"§ 3, stk. 1", "A20250129829", "792 b", 1⟩, ⟨"§ 6, stk. 1", "A20250129829", "721", 1⟩, ⟨"§ 6, stk. 1", "A20250129829", "722", 0⟩, ⟨"§ 6, stk. 4", "A20250129829", "792 f", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20220087330
