import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260046829

namespace DkLaw.C.B20140079905
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 8", "A20260043229", "361", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 2", "A20260046829", "3", 1⟩, ⟨"§ 2", "A20260046829", "3", 9⟩, ⟨"§ 3, stk. 2", "A20260046829", "62", 0⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := [⟨"§ 2", "A20260046829 § 3, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.B20140079905
