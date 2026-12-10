import DkLaw.Basic
import DkLaw.D.A20250005230

namespace DkLaw.C.B20250045005
open DkLaw

def extRefs_A20250005230_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250005230", "21", 0⟩, ⟨"§ 2, stk. 1", "A20250005230", "28", 0⟩, ⟨"§ 2, stk. 1", "A20250005230", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20250005230", "6", 3⟩]
def expectedExtFaults_A20250005230_0 : List ParaFault := []
theorem ext_verified_A20250005230_0 : checkExtParaRefsTo DkLaw.D.A20250005230.law extRefs_A20250005230_0 = expectedExtFaults_A20250005230_0 := by decide +kernel

end DkLaw.C.B20250045005
