import DkLaw.Basic
import DkLaw.D.A20250174129

namespace DkLaw.C.B19980004105
open DkLaw

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250174129", "12", 2⟩, ⟨"§ 12", "A20250174129", "53", 0⟩, ⟨"§ 18, stk. 2", "A20250174129", "13", 1⟩, ⟨"§ 18, stk. 2", "A20250174129", "13", 2⟩, ⟨"§ 25, stk. 1", "A20250174129", "34", 0⟩, ⟨"§ 25, stk. 1", "A20250174129", "35", 0⟩, ⟨"§ 25, stk. 1", "A20250174129", "33", 0⟩, ⟨"§ 25, stk. 2", "A20250174129", "36", 0⟩, ⟨"§ 29, stk. 1", "A20250174129", "13", 1⟩, ⟨"§ 29, stk. 3", "A20250174129", "13", 1⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

end DkLaw.C.B19980004105
