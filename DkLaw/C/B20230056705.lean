import DkLaw.Basic
import DkLaw.D.A20250068129

namespace DkLaw.C.B20230056705
open DkLaw

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20250068129", "31", 2⟩, ⟨"§ 6, stk. 6", "A20250068129", "31", 6⟩, ⟨"Indledning (hjemmel)", "A20250068129", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20250068129", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20250068129", "61", 1⟩, ⟨"Indledning (hjemmel)", "A20250068129", "81", 2⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

end DkLaw.C.B20230056705
