import DkLaw.Basic
import DkLaw.D.A20120010129

namespace DkLaw.C.B20240177605
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 15", "A20120010129", "9", 0⟩, ⟨"§ 18", "A20120010129", "3", 0⟩, ⟨"§ 39", "A20120010129", "3", 0⟩, ⟨"§ 58", "A20120010129", "3", 0⟩, ⟨"§ 65", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

end DkLaw.C.B20240177605
