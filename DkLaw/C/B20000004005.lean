import DkLaw.Basic
import DkLaw.D.A20240039129

namespace DkLaw.C.B20000004005
open DkLaw

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240039129", "12", 0⟩, ⟨"§ 10, stk. 1", "A20240039129", "8", 0⟩, ⟨"§ 13, stk. 1", "A20240039129", "4", 1⟩, ⟨"§ 13, stk. 1", "A20240039129", "8", 4⟩, ⟨"§ 13, stk. 1", "A20240039129", "8", 5⟩, ⟨"§ 13, stk. 1", "A20240039129", "8", 6⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := []
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

end DkLaw.C.B20000004005
