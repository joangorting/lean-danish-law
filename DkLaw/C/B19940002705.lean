import DkLaw.Basic
import DkLaw.D.A20250174129

namespace DkLaw.C.B19940002705
open DkLaw

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250174129", "33", 1⟩, ⟨"§ 3", "A20250174129", "18", 1⟩, ⟨"§ 4", "A20250174129", "24", 2⟩, ⟨"§ 5", "A20250174129", "25", 1⟩, ⟨"§ 5", "A20250174129", "25", 2⟩, ⟨"§ 5", "A20250174129", "26", 0⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

end DkLaw.C.B19940002705
