import DkLaw.Basic
import DkLaw.D.B20190005805

namespace DkLaw.C.B20250145205
open DkLaw

def extRefs_B20190005805_0 : List ExtParaRef := [⟨"§ 24, stk. 1", "B20190005805", "23", 3⟩, ⟨"§ 24, stk. 2", "B20190005805", "23", 4⟩]
def expectedExtFaults_B20190005805_0 : List ParaFault := [⟨"§ 24, stk. 2", "B20190005805 § 23, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_B20190005805_0 : checkExtParaRefsTo DkLaw.D.B20190005805.law extRefs_B20190005805_0 = expectedExtFaults_B20190005805_0 := by decide +kernel

end DkLaw.C.B20250145205
