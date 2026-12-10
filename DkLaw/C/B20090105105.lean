import DkLaw.Basic
import DkLaw.D.A20240104529
import DkLaw.D.A20250129429

namespace DkLaw.C.B20090105105
open DkLaw

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240104529", "5", 0⟩, ⟨"§ 2, stk. 1", "A20240104529", "11", 0⟩, ⟨"§ 2, stk. 1", "A20240104529", "21", 2⟩, ⟨"§ 2, stk. 2", "A20240104529", "24", 0⟩, ⟨"§ 2, stk. 2", "A20240104529", "29", 0⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := []
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1", "A20250129429", "68", 0⟩, ⟨"§ 1", "A20250129429", "69", 0⟩, ⟨"§ 1", "A20250129429", "765", 0⟩, ⟨"§ 1", "A20250129429", "777", 0⟩, ⟨"§ 1", "A20250129429", "809", 2⟩, ⟨"§ 2, stk. 2", "A20250129429", "71", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := [⟨"§ 1", "A20250129429 § 765", "missing_para"⟩, ⟨"§ 1", "A20250129429 § 777", "missing_para"⟩, ⟨"§ 1", "A20250129429 § 809", "missing_para"⟩]
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20090105105
