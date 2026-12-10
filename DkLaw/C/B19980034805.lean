import DkLaw.Basic
import DkLaw.D.A20250174129

namespace DkLaw.C.B19980034805
open DkLaw

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 21", "A20250174129", "67", 2⟩, ⟨"§ 21", "A20250174129", "60", 0⟩, ⟨"§ 21", "A20250174129", "66", 0⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

end DkLaw.C.B19980034805
