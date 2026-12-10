import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20160097605
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20260011829", "32", 2⟩, ⟨"§ 13, stk. 1", "A20260011829", "32", 4⟩, ⟨"§ 28", "A20260011829", "37", 1⟩, ⟨"§ 38, stk. 2", "A20260011829", "118", 10⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20160097605
