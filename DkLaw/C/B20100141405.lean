import DkLaw.Basic
import DkLaw.D.A20240104529
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.B20100141405
open DkLaw

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240104529", "5", 0⟩, ⟨"§ 2, stk. 1", "A20240104529", "11", 0⟩, ⟨"§ 2, stk. 1", "A20240104529", "13 d", 0⟩, ⟨"§ 2, stk. 1", "A20240104529", "13 e", 0⟩, ⟨"§ 2, stk. 1", "A20240104529", "21", 2⟩, ⟨"§ 2, stk. 2", "A20240104529", "24", 0⟩, ⟨"§ 2, stk. 2", "A20240104529", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20240104529", "42", 0⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20240104529 § 13 d", "repealed_para"⟩, ⟨"§ 2, stk. 1", "A20240104529 § 13 e", "repealed_para"⟩]
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1", "A20250129429", "68", 0⟩, ⟨"§ 1", "A20250129429", "69", 0⟩, ⟨"§ 2, stk. 2", "A20250129429", "71", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1", "A20250129829", "765", 0⟩, ⟨"§ 1", "A20250129829", "777", 0⟩, ⟨"§ 1", "A20250129829", "809", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20100141405
