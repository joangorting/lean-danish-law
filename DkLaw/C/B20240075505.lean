import DkLaw.Basic
import DkLaw.D.A20250068129

namespace DkLaw.C.B20240075505
open DkLaw

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250068129", "76", 1⟩, ⟨"Indledning (hjemmel)", "A20250068129", "60 d", 4⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

end DkLaw.C.B20240075505
