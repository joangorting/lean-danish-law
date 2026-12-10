import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260067529

namespace DkLaw.C.A20200001229
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20250129429", "68", 0⟩, ⟨"§ 3, stk. 4", "A20250129429", "70", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260067529_0 : List ExtParaRef := [⟨"§ 3, stk. 8", "A20260067529", "6", 0⟩, ⟨"§ 5 a, stk. 1", "A20260067529", "41", 0⟩]
def expectedExtFaults_A20260067529_0 : List ParaFault := []
theorem ext_verified_A20260067529_0 : checkExtParaRefsTo DkLaw.D.A20260067529.law extRefs_A20260067529_0 = expectedExtFaults_A20260067529_0 := by decide +kernel

end DkLaw.C.A20200001229
