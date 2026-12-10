import DkLaw.Basic
import DkLaw.D.A20250174129

namespace DkLaw.C.B19960025505
open DkLaw

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 1", "A20250174129", "56", 1⟩, ⟨"§ 1", "A20250174129", "56", 2⟩, ⟨"§ 2", "A20250174129", "57", 0⟩, ⟨"§ 4", "A20250174129", "10", 0⟩, ⟨"§ 4", "A20250174129", "11", 0⟩, ⟨"§ 5", "A20250174129", "57", 0⟩, ⟨"§ 7, stk. 2", "A20250174129", "58", 0⟩, ⟨"§ 13, stk. 2", "A20250174129", "60", 0⟩, ⟨"§ 13, stk. 2", "A20250174129", "66", 0⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

end DkLaw.C.B19960025505
