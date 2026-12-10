import DkLaw.Basic
import DkLaw.D.A20220095829

namespace DkLaw.C.A20250069830
open DkLaw

def extRefs_A20220095829_0 : List ExtParaRef := [⟨"§ 15, stk. 3", "A20220095829", "1", 4⟩, ⟨"§ 15, stk. 3", "A20220095829", "1", 5⟩, ⟨"§ 15, stk. 3", "A20220095829", "1", 6⟩, ⟨"§ 15, stk. 3", "A20220095829", "1", 7⟩, ⟨"§ 15, stk. 3", "A20220095829", "1", 8⟩]
def expectedExtFaults_A20220095829_0 : List ParaFault := [⟨"§ 15, stk. 3", "A20220095829 § 1, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20220095829_0 : checkExtParaRefsTo DkLaw.D.A20220095829.law extRefs_A20220095829_0 = expectedExtFaults_A20220095829_0 := by decide +kernel

end DkLaw.C.A20250069830
