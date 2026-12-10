import DkLaw.Basic
import DkLaw.D.A20250113529

namespace DkLaw.C.B20240002505
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250113529", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20250113529", "49", 0⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

end DkLaw.C.B20240002505
