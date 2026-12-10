import DkLaw.Basic
import DkLaw.D.A20260043829

namespace DkLaw.C.B20250140105
open DkLaw

def extRefs_A20260043829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260043829", "2", 0⟩, ⟨"§ 2, stk. 2", "A20260043829", "2", 0⟩, ⟨"§ 15, stk. 1", "A20260043829", "3", 6⟩, ⟨"§ 25, stk. 1", "A20260043829", "6 a", 0⟩, ⟨"§ 25, stk. 2", "A20260043829", "9", 1⟩, ⟨"§ 27, stk. 5", "A20260043829", "9", 1⟩, ⟨"§ 28, stk. 3", "A20260043829", "9", 1⟩, ⟨"§ 29, stk. 1", "A20260043829", "6 a", 0⟩, ⟨"§ 29, stk. 2", "A20260043829", "9", 1⟩, ⟨"§ 31, stk. 5", "A20260043829", "9", 1⟩, ⟨"§ 32, stk. 3", "A20260043829", "9", 1⟩]
def expectedExtFaults_A20260043829_0 : List ParaFault := []
theorem ext_verified_A20260043829_0 : checkExtParaRefsTo DkLaw.D.A20260043829.law extRefs_A20260043829_0 = expectedExtFaults_A20260043829_0 := by decide +kernel

end DkLaw.C.B20250140105
