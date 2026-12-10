import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20010060205
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260054429", "74", 3⟩, ⟨"§ 4, stk. 3", "A20260054429", "74", 3⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"§ 4, stk. 2", "A20260054429 § 74, stk. 3", "stk_out_of_range"⟩, ⟨"§ 4, stk. 3", "A20260054429 § 74, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20010060205
