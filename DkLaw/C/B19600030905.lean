import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B19600030905
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260011829", "47", 5⟩, ⟨"§ 4, stk. 2", "A20260011829", "46", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := [⟨"§ 4, stk. 2", "A20260011829 § 47, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B19600030905
