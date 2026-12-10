import DkLaw.Basic
import DkLaw.D.A20180111529

namespace DkLaw.C.B20200172205
open DkLaw

def extRefs_A20180111529_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20180111529", "1", 2⟩, ⟨"§ 4, stk. 2", "A20180111529", "1", 2⟩, ⟨"§ 4, stk. 3", "A20180111529", "1", 2⟩]
def expectedExtFaults_A20180111529_0 : List ParaFault := [⟨"§ 4, stk. 1", "A20180111529 § 1, stk. 2", "stk_out_of_range"⟩, ⟨"§ 4, stk. 2", "A20180111529 § 1, stk. 2", "stk_out_of_range"⟩, ⟨"§ 4, stk. 3", "A20180111529 § 1, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20180111529_0 : checkExtParaRefsTo DkLaw.D.A20180111529.law extRefs_A20180111529_0 = expectedExtFaults_A20180111529_0 := by decide +kernel

end DkLaw.C.B20200172205
