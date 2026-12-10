import DkLaw.Basic
import DkLaw.D.A20250068129

namespace DkLaw.C.B20200188305
open DkLaw

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 3, stk. 7", "A20250068129", "22", 1⟩, ⟨"§ 3, stk. 10", "A20250068129", "2", 0⟩, ⟨"§ 15, stk. 1", "A20250068129", "22", 1⟩, ⟨"§ 15, stk. 2", "A20250068129", "22", 1⟩, ⟨"§ 17", "A20250068129", "22", 1⟩, ⟨"§ 19", "A20250068129", "21", 2⟩, ⟨"§ 20, stk. 1", "A20250068129", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20250068129", "21", 1⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

end DkLaw.C.B20200188305
