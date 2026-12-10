import DkLaw.Basic
import DkLaw.D.A20250068129

namespace DkLaw.C.B20250108405
open DkLaw

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 1", "A20250068129", "60 a", 1⟩, ⟨"§ 1", "A20250068129", "60 a", 6⟩, ⟨"§ 1", "A20250068129", "60 a", 2⟩, ⟨"§ 2, stk. 1", "A20250068129", "60 a", 1⟩, ⟨"§ 2, stk. 1", "A20250068129", "60 a", 6⟩, ⟨"§ 3, stk. 1", "A20250068129", "60 a", 6⟩, ⟨"§ 4, stk. 2", "A20250068129", "60 a", 6⟩, ⟨"§ 4, stk. 3", "A20250068129", "60 a", 6⟩, ⟨"§ 5", "A20250068129", "76", 1⟩, ⟨"Indledning (hjemmel)", "A20250068129", "60 a", 5⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

end DkLaw.C.B20250108405
