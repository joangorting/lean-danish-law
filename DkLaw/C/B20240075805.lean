import DkLaw.Basic
import DkLaw.D.A20250099529
import DkLaw.D.A20260097029

namespace DkLaw.C.B20240075805
open DkLaw

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20250099529", "39 b", 0⟩, ⟨"§ 9, stk. 2", "A20250099529", "39 b", 0⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := [⟨"§ 9, stk. 1", "A20250099529 § 39 b", "missing_para"⟩, ⟨"§ 9, stk. 2", "A20250099529 § 39 b", "missing_para"⟩]
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1", "A20260097029", "39 b", 0⟩, ⟨"§ 2, stk. 1", "A20260097029", "39 b", 0⟩, ⟨"§ 4, stk. 1", "A20260097029", "29", 0⟩, ⟨"§ 4, stk. 1", "A20260097029", "31", 0⟩, ⟨"§ 6, stk. 2", "A20260097029", "5", 3⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20240075805
