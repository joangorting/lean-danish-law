import DkLaw.Basic
import DkLaw.D.A20070124029
import DkLaw.D.A20230039529

namespace DkLaw.C.B19980095405
open DkLaw

def extRefs_A20070124029_0 : List ExtParaRef := [⟨"§ 1", "A20070124029", "1 a", 2⟩, ⟨"§ 1", "A20070124029", "4", 2⟩]
def expectedExtFaults_A20070124029_0 : List ParaFault := []
theorem ext_verified_A20070124029_0 : checkExtParaRefsTo DkLaw.D.A20070124029.law extRefs_A20070124029_0 = expectedExtFaults_A20070124029_0 := by decide +kernel

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 1", "A20230039529", "38", 2⟩, ⟨"§ 1", "A20230039529", "36", 3⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := [⟨"§ 1", "A20230039529 § 38, stk. 2", "stk_out_of_range"⟩, ⟨"§ 1", "A20230039529 § 36, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

end DkLaw.C.B19980095405
