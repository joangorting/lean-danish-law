import DkLaw.Basic
import DkLaw.D.A20250113529

namespace DkLaw.C.B20250081105
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 16", "A20250113529", "22", 0⟩, ⟨"§ 17", "A20250113529", "44", 0⟩, ⟨"§ 19", "A20250113529", "77", 0⟩, ⟨"§ 20", "A20250113529", "80", 0⟩, ⟨"§ 21, stk. 1", "A20250113529", "93", 0⟩, ⟨"§ 21, stk. 2", "A20250113529", "94", 0⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

end DkLaw.C.B20250081105
