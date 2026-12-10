import DkLaw.Basic
import DkLaw.D.A20250032129

namespace DkLaw.C.B20080078105
open DkLaw

def extRefs_A20250032129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250032129", "48", 1⟩, ⟨"§ 7, stk. 1", "A20250032129", "48", 0⟩, ⟨"§ 10, stk. 1", "A20250032129", "9", 1⟩, ⟨"§ 11, stk. 1", "A20250032129", "59", 0⟩, ⟨"§ 12, stk. 1", "A20250032129", "16", 2⟩, ⟨"§ 12, stk. 1", "A20250032129", "29", 2⟩, ⟨"§ 12, stk. 1", "A20250032129", "48", 0⟩, ⟨"§ 13, stk. 2", "A20250032129", "48", 0⟩, ⟨"§ 17, stk. 3", "A20250032129", "48", 0⟩]
def expectedExtFaults_A20250032129_0 : List ParaFault := []
theorem ext_verified_A20250032129_0 : checkExtParaRefsTo DkLaw.D.A20250032129.law extRefs_A20250032129_0 = expectedExtFaults_A20250032129_0 := by decide +kernel

end DkLaw.C.B20080078105
