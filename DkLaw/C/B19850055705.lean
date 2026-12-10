import DkLaw.Basic
import DkLaw.D.A20260097029

namespace DkLaw.C.B19850055705
open DkLaw

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 30, stk. 2", "A20260097029", "14", 3⟩, ⟨"§ 35", "A20260097029", "19", 1⟩, ⟨"§ 36, stk. 1", "A20260097029", "27", 1⟩, ⟨"§ 36, stk. 2", "A20260097029", "13", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := [⟨"§ 36, stk. 1", "A20260097029 § 27", "repealed_para"⟩]
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B19850055705
