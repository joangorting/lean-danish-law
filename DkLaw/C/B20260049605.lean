import DkLaw.Basic
import DkLaw.D.A20250005230

namespace DkLaw.C.B20260049605
open DkLaw

def extRefs_A20250005230_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250005230", "38", 0⟩, ⟨"§ 1, stk. 1", "A20250005230", "42", 0⟩, ⟨"§ 1, stk. 2", "A20250005230", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20250005230", "55", 4⟩]
def expectedExtFaults_A20250005230_0 : List ParaFault := []
theorem ext_verified_A20250005230_0 : checkExtParaRefsTo DkLaw.D.A20250005230.law extRefs_A20250005230_0 = expectedExtFaults_A20250005230_0 := by decide +kernel

end DkLaw.C.B20260049605
