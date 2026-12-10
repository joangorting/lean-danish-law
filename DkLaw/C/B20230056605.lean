import DkLaw.Basic
import DkLaw.D.A20250068129

namespace DkLaw.C.B20230056605
open DkLaw

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250068129", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20250068129", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20250068129", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20250068129", "5", 1⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

end DkLaw.C.B20230056605
