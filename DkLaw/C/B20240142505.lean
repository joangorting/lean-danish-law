import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20240142505
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260011829", "105", 0⟩, ⟨"§ 4, stk. 2", "A20260011829", "108", 0⟩, ⟨"§ 4, stk. 2", "A20260011829", "110", 0⟩, ⟨"§ 4, stk. 2", "A20260011829", "115", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20240142505
