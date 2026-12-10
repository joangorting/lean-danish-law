import DkLaw.Basic
import DkLaw.D.A20250068129

namespace DkLaw.C.B20110039905
open DkLaw

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 1", "A20250068129", "50", 0⟩, ⟨"§ 2, stk. 1", "A20250068129", "41", 0⟩, ⟨"§ 2, stk. 1", "A20250068129", "50", 0⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

end DkLaw.C.B20110039905
