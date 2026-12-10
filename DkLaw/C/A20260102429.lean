import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260097029

namespace DkLaw.C.A20260102429
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2 c, stk. 1", "A20250129429", "236", 1⟩, ⟨"§ 2 c, stk. 2", "A20250129429", "236", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2, stk. 6", "A20250129829", "694", 0⟩, ⟨"§ 2, stk. 6", "A20250129829", "698", 0⟩, ⟨"§ 2 b, stk. 4", "A20250129829", "698", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 4 a, stk. 2", "A20260097029", "1 a", 0⟩, ⟨"§ 4 a, stk. 4", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.A20260102429
