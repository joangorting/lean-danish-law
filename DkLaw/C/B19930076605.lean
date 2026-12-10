import DkLaw.Basic
import DkLaw.D.A20220002929

namespace DkLaw.C.B19930076605
open DkLaw

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 5", "A20220002929", "86", 3⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := [⟨"§ 5", "A20220002929 § 86, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

end DkLaw.C.B19930076605
