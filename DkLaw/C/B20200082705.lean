import DkLaw.Basic
import DkLaw.D.A20250113529

namespace DkLaw.C.B20200082705
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250113529", "1", 1⟩, ⟨"§ 1, stk. 2", "A20250113529", "1", 1⟩, ⟨"§ 10", "A20250113529", "1", 1⟩, ⟨"§ 13, stk. 2", "A20250113529", "1", 1⟩, ⟨"§ 13, stk. 2", "A20250113529", "1", 3⟩, ⟨"§ 13, stk. 2", "A20250113529", "1", 4⟩, ⟨"§ 14, stk. 1", "A20250113529", "1", 1⟩, ⟨"§ 16, stk. 1", "A20250113529", "1", 1⟩, ⟨"§ 17, stk. 1", "A20250113529", "1", 3⟩, ⟨"§ 17, stk. 1", "A20250113529", "1", 4⟩, ⟨"§ 17, stk. 2", "A20250113529", "1", 3⟩, ⟨"§ 17, stk. 2", "A20250113529", "1", 4⟩, ⟨"§ 18", "A20250113529", "10", 1⟩, ⟨"§ 18", "A20250113529", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20250113529", "8", 5⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

end DkLaw.C.B20200082705
