import DkLaw.Basic
import DkLaw.D.A20250113529

namespace DkLaw.C.B20240083205
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20250113529", "1", 1⟩, ⟨"§ 2, stk. 3", "A20250113529", "105 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250113529", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250113529", "3 a", 0⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

end DkLaw.C.B20240083205
