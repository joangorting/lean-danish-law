import DkLaw.Basic
import DkLaw.D.A20260063929

namespace DkLaw.C.B20080078205
open DkLaw

def extRefs_A20260063929_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20260063929", "2", 3⟩, ⟨"§ 12, stk. 3", "A20260063929", "10", 7⟩, ⟨"§ 12, stk. 3", "A20260063929", "10", 6⟩]
def expectedExtFaults_A20260063929_0 : List ParaFault := [⟨"§ 12, stk. 3", "A20260063929 § 10, stk. 7", "stk_out_of_range"⟩, ⟨"§ 12, stk. 3", "A20260063929 § 10, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20260063929_0 : checkExtParaRefsTo DkLaw.D.A20260063929.law extRefs_A20260063929_0 = expectedExtFaults_A20260063929_0 := by decide +kernel

end DkLaw.C.B20080078205
