import DkLaw.Basic
import DkLaw.D.A20120010129

namespace DkLaw.C.B19960042605
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20120010129", "5", 0⟩, ⟨"§ 8, stk. 2", "A20120010129", "12", 0⟩, ⟨"§ 8, stk. 2", "A20120010129", "13", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

end DkLaw.C.B19960042605
