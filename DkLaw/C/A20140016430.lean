import DkLaw.Basic
import DkLaw.D.A20250033129

namespace DkLaw.C.A20140016430
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 34, stk. 1", "A20250033129", "219", 0⟩, ⟨"§ 34, stk. 1", "A20250033129", "221", 0⟩, ⟨"§ 34, stk. 1", "A20250033129", "224", 0⟩, ⟨"§ 34, stk. 1", "A20250033129", "233", 0⟩, ⟨"§ 34, stk. 1", "A20250033129", "235", 0⟩, ⟨"§ 34, stk. 4", "A20250033129", "224", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.A20140016430
