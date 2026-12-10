import DkLaw.Basic
import DkLaw.D.A20120010129

namespace DkLaw.C.B20030071105
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20120010129", "2", 1⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

end DkLaw.C.B20030071105
