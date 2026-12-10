import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B19970073005
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 19, stk. 3", "A20260011829", "13", 4⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := [⟨"§ 19, stk. 3", "A20260011829 § 13, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B19970073005
