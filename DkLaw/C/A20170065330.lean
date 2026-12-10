import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20250129429

namespace DkLaw.C.A20170065330
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20240043529", "105", 0⟩, ⟨"§ 3, stk. 2", "A20240043529", "106", 0⟩, ⟨"§ 3, stk. 2", "A20240043529", "103", 0⟩, ⟨"§ 3, stk. 2", "A20240043529", "104", 0⟩, ⟨"§ 3, stk. 2", "A20240043529", "107", 0⟩, ⟨"§ 3, stk. 2", "A20240043529", "122", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20250129429", "152", 0⟩, ⟨"§ 9, stk. 3", "A20250129429", "152 c", 0⟩, ⟨"§ 9, stk. 3", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20170065330
