import DkLaw.Basic
import DkLaw.D.A20230101029
import DkLaw.D.A20250068129

namespace DkLaw.C.B20240091805
open DkLaw

def extRefs_A20230101029_0 : List ExtParaRef := [⟨"§ 10", "A20230101029", "29", 3⟩]
def expectedExtFaults_A20230101029_0 : List ParaFault := []
theorem ext_verified_A20230101029_0 : checkExtParaRefsTo DkLaw.D.A20230101029.law extRefs_A20230101029_0 = expectedExtFaults_A20230101029_0 := by decide +kernel

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20250068129", "31", 4⟩, ⟨"§ 5, stk. 2", "A20250068129", "31", 4⟩, ⟨"§ 6, stk. 1", "A20250068129", "3", 0⟩, ⟨"§ 6, stk. 1", "A20250068129", "4", 0⟩, ⟨"§ 6, stk. 1", "A20250068129", "31", 4⟩, ⟨"§ 10", "A20250068129", "31", 4⟩, ⟨"Indledning (hjemmel)", "A20250068129", "31", 3⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

end DkLaw.C.B20240091805
