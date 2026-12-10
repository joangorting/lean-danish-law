import DkLaw.Basic
import DkLaw.D.A20190013229
import DkLaw.D.A20250122229

namespace DkLaw.C.B19880075705
open DkLaw

def extRefs_A20190013229_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20190013229", "5", 0⟩]
def expectedExtFaults_A20190013229_0 : List ParaFault := []
theorem ext_verified_A20190013229_0 : checkExtParaRefsTo DkLaw.D.A20190013229.law extRefs_A20190013229_0 = expectedExtFaults_A20190013229_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 3", "A20250122229", "23", 2⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := [⟨"§ 3", "A20250122229 § 23, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

end DkLaw.C.B19880075705
