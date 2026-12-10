import DkLaw.Basic
import DkLaw.D.A20250113529

namespace DkLaw.C.B20190009905
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250113529", "1", 2⟩, ⟨"§ 1, stk. 1", "A20250113529", "7", 2⟩, ⟨"§ 1, stk. 2", "A20250113529", "1", 2⟩, ⟨"§ 9", "A20250113529", "7", 2⟩, ⟨"§ 10, stk. 2", "A20250113529", "1", 2⟩, ⟨"§ 10, stk. 2", "A20250113529", "7", 2⟩, ⟨"§ 11, stk. 1", "A20250113529", "1", 2⟩, ⟨"§ 11, stk. 2", "A20250113529", "7", 2⟩, ⟨"§ 11, stk. 4", "A20250113529", "7", 2⟩, ⟨"§ 13, stk. 1", "A20250113529", "1", 2⟩, ⟨"§ 13, stk. 2", "A20250113529", "7", 2⟩, ⟨"§ 14", "A20250113529", "10", 1⟩, ⟨"§ 14", "A20250113529", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20250113529", "8", 5⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

end DkLaw.C.B20190009905
