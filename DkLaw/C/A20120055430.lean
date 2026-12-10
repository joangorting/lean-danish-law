import DkLaw.Basic
import DkLaw.D.A20120010129

namespace DkLaw.C.A20120055430
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20120010129", "2", 0⟩, ⟨"§ 8, stk. 2", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

end DkLaw.C.A20120055430
