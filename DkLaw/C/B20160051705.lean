import DkLaw.Basic
import DkLaw.D.A20240115029
import DkLaw.D.A20250068129

namespace DkLaw.C.B20160051705
open DkLaw

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240115029", "12", 4⟩, ⟨"§ 4, stk. 1", "A20240115029", "12", 1⟩, ⟨"§ 4, stk. 1", "A20240115029", "51 a", 3⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := [⟨"§ 4, stk. 1", "A20240115029 § 51 a", "missing_para"⟩]
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250068129", "51 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250068129", "51 a", 7⟩, ⟨"Indledning (hjemmel)", "A20250068129", "75 a", 2⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

end DkLaw.C.B20160051705
