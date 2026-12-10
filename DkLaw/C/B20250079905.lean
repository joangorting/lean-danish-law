import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20250079905
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260011829", "120 c", 4⟩, ⟨"§ 2, stk. 1", "A20260011829", "120 c", 1⟩, ⟨"§ 2, stk. 2", "A20260011829", "120 c", 1⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20250079905
