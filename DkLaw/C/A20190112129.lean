import DkLaw.Basic
import DkLaw.D.A20140043329

namespace DkLaw.C.A20190112129
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 3", "A20140043329", "3", 0⟩, ⟨"§ 3", "A20140043329", "9 a", 0⟩, ⟨"§ 3", "A20140043329", "10", 0⟩, ⟨"§ 3", "A20140043329", "18", 0⟩, ⟨"§ 3", "A20140043329", "22", 0⟩, ⟨"§ 3", "A20140043329", "26", 0⟩, ⟨"§ 5, stk. 2", "A20140043329", "8", 0⟩, ⟨"§ 5, stk. 2", "A20140043329", "24", 0⟩, ⟨"§ 5, stk. 3", "A20140043329", "24", 0⟩, ⟨"§ 5, stk. 6", "A20140043329", "24", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

end DkLaw.C.A20190112129
