import DkLaw.Basic
import DkLaw.D.A20250005230

namespace DkLaw.C.B20250045205
open DkLaw

def extRefs_A20250005230_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250005230", "11", 0⟩, ⟨"§ 1, stk. 1", "A20250005230", "19", 0⟩]
def expectedExtFaults_A20250005230_0 : List ParaFault := []
theorem ext_verified_A20250005230_0 : checkExtParaRefsTo DkLaw.D.A20250005230.law extRefs_A20250005230_0 = expectedExtFaults_A20250005230_0 := by decide +kernel

end DkLaw.C.B20250045205
