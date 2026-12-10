import DkLaw.Basic
import DkLaw.D.A20120010129

namespace DkLaw.C.B20220122605
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 16", "A20120010129", "9", 0⟩, ⟨"§ 19", "A20120010129", "16", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

end DkLaw.C.B20220122605
