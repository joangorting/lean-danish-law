import DkLaw.Basic
import DkLaw.D.B20260020105

namespace DkLaw.C.B20090114205
open DkLaw

def extRefs_B20260020105_0 : List ExtParaRef := [⟨"§ 10", "B20260020105", "7", 2⟩, ⟨"§ 10", "B20260020105", "7", 3⟩, ⟨"§ 10", "B20260020105", "7", 4⟩]
def expectedExtFaults_B20260020105_0 : List ParaFault := [⟨"§ 10", "B20260020105 § 7, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_B20260020105_0 : checkExtParaRefsTo DkLaw.D.B20260020105.law extRefs_B20260020105_0 = expectedExtFaults_B20260020105_0 := by decide +kernel

end DkLaw.C.B20090114205
