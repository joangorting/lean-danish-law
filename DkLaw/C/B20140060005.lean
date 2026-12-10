import DkLaw.Basic
import DkLaw.D.B20260085705

namespace DkLaw.C.B20140060005
open DkLaw

def extRefs_B20260085705_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "B20260085705", "12", 2⟩, ⟨"§ 5, stk. 5", "B20260085705", "12", 4⟩]
def expectedExtFaults_B20260085705_0 : List ParaFault := [⟨"§ 5, stk. 5", "B20260085705 § 12, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_B20260085705_0 : checkExtParaRefsTo DkLaw.D.B20260085705.law extRefs_B20260085705_0 = expectedExtFaults_B20260085705_0 := by decide +kernel

end DkLaw.C.B20140060005
