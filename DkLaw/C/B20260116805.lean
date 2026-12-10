import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20260116805
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20260011829", "84", 2⟩, ⟨"§ 37, stk. 3", "A20260011829", "118", 1⟩, ⟨"§ 37, stk. 4", "A20260011829", "118", 16⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20260116805
