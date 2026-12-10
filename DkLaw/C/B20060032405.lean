import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20060032405
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260011829", "80", 1⟩, ⟨"§ 1, stk. 2", "A20260011829", "80", 1⟩, ⟨"§ 4", "A20260011829", "80 a", 1⟩, ⟨"§ 5", "A20260011829", "80 a", 1⟩, ⟨"§ 7, stk. 1", "A20260011829", "80", 4⟩, ⟨"§ 7, stk. 1", "A20260011829", "80 a", 6⟩, ⟨"§ 7, stk. 1", "A20260011829", "80", 1⟩, ⟨"§ 7, stk. 1", "A20260011829", "80 a", 4⟩, ⟨"§ 8", "A20260011829", "80 b", 1⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20060032405
