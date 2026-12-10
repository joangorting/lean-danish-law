import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260038329

namespace DkLaw.C.A20260036429
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 28 b, stk. 3", "A20250129429", "152", 0⟩, ⟨"§ 28 b, stk. 3", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"§ 13 a, stk. 3", "A20260038329", "3", 7⟩, ⟨"§ 13 a, stk. 3", "A20260038329", "3", 9⟩, ⟨"§ 16, stk. 8", "A20260038329", "6", 8⟩, ⟨"§ 16, stk. 8", "A20260038329", "6", 9⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

end DkLaw.C.A20260036429
